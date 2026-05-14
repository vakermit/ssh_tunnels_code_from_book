#!/usr/bin/env bash
#
# deploy.sh — Full deployment pipeline with SSH tunnel lifecycle management
#
# This script:
# 1. Establishes SSH tunnel to internal database
# 2. Runs database migrations through the tunnel
# 3. Deploys application code via bastion
# 4. Runs smoke tests
# 5. Tears down the tunnel (even on failure)
#
# Usage: ./deploy.sh [staging|production]

set -euo pipefail

ENVIRONMENT="${1:-staging}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Required environment variable (set in CI secrets or export before running)
: "${DB_PASSWORD:?DB_PASSWORD must be set}"

# Configuration per environment
case "${ENVIRONMENT}" in
    staging)
        BASTION="bastion.staging.example.com"
        DB_HOST="db.staging.internal"
        APP_HOST="app.staging.internal"
        DB_PORT=5432
        LOCAL_DB_PORT=15432
        SSH_USER="deploy"
        SSH_KEY="${HOME}/.ssh/staging_ed25519"
        ;;
    production)
        BASTION="bastion.prod.example.com"
        DB_HOST="db-primary.prod.internal"
        APP_HOST="app.prod.internal"
        DB_PORT=5432
        LOCAL_DB_PORT=15433
        SSH_USER="deploy"
        SSH_KEY="${HOME}/.ssh/prod_ed25519"
        ;;
    *)
        echo "Unknown environment: ${ENVIRONMENT}" >&2
        exit 1
        ;;
esac

TUNNEL_SOCKET="/tmp/deploy-tunnel-${ENVIRONMENT}.sock"
DEPLOY_LOG="/tmp/deploy-${ENVIRONMENT}-$(date +%Y%m%d-%H%M%S).log"

# Cleanup function — ALWAYS runs, even on error
cleanup() {
    local exit_code=$?
    echo "Cleaning up..."
    
    # Tear down tunnel
    if [[ -S "${TUNNEL_SOCKET}" ]]; then
        ssh -S "${TUNNEL_SOCKET}" -O exit dummy 2>/dev/null || true
        echo "Tunnel closed."
    fi
    
    if (( exit_code != 0 )); then
        echo "DEPLOYMENT FAILED (exit code: ${exit_code})"
        echo "See log: ${DEPLOY_LOG}"
        # Send failure notification
        curl -s -X POST "${SLACK_WEBHOOK:-/dev/null}" \
            -d "{\"text\":\"DEPLOY FAILED: ${ENVIRONMENT} (exit ${exit_code})\"}" 2>/dev/null || true
    fi
    
    exit "${exit_code}"
}
trap cleanup EXIT

# Logging
exec > >(tee -a "${DEPLOY_LOG}") 2>&1

echo "═══════════════════════════════════════════════════"
echo " Deploying to ${ENVIRONMENT}"
echo " $(date)"
echo "═══════════════════════════════════════════════════"

# Step 1: Establish tunnel
echo "[1/5] Establishing SSH tunnel to ${DB_HOST}..."
ssh -f -N -M -S "${TUNNEL_SOCKET}" \
    -o ExitOnForwardFailure=yes \
    -o ServerAliveInterval=15 \
    -o ServerAliveCountMax=3 \
    -o ConnectTimeout=10 \
    -i "${SSH_KEY}" \
    -L "${LOCAL_DB_PORT}:${DB_HOST}:${DB_PORT}" \
    "${SSH_USER}@${BASTION}"

# Verify tunnel is working
sleep 1
if ! ssh -S "${TUNNEL_SOCKET}" -O check dummy 2>/dev/null; then
    echo "ERROR: Tunnel failed to establish" >&2
    exit 1
fi
echo "Tunnel active: localhost:${LOCAL_DB_PORT} -> ${DB_HOST}:${DB_PORT}"

# Step 2: Run database migrations
echo "[2/5] Running database migrations..."
DATABASE_URL="postgresql://deploy:${DB_PASSWORD}@localhost:${LOCAL_DB_PORT}/appdb" \
    alembic upgrade head

echo "Migrations complete."

# Step 3: Deploy application code
echo "[3/5] Deploying application..."
ssh -i "${SSH_KEY}" -o ProxyJump="${SSH_USER}@${BASTION}" \
    "${SSH_USER}@${APP_HOST}" \
    "cd /opt/app && git pull origin main && pip install -r requirements.txt && sudo systemctl restart app"

echo "Application deployed."

# Step 4: Wait for app to start
echo "[4/5] Waiting for application startup..."
sleep 5

# Step 5: Smoke tests
echo "[5/5] Running smoke tests..."

# Test the app's health endpoint through the bastion
HEALTH_STATUS=$(ssh -i "${SSH_KEY}" -o ProxyJump="${SSH_USER}@${BASTION}" \
    "${SSH_USER}@${APP_HOST}" \
    "curl -s -o /dev/null -w '%{http_code}' http://localhost:8000/health")

if [[ "${HEALTH_STATUS}" != "200" ]]; then
    echo "ERROR: Health check failed (HTTP ${HEALTH_STATUS})" >&2
    exit 1
fi

echo "═══════════════════════════════════════════════════"
echo " DEPLOYMENT SUCCESSFUL"
echo " Environment: ${ENVIRONMENT}"
echo " Time: $(date)"
echo "═══════════════════════════════════════════════════"

# Success notification
curl -s -X POST "${SLACK_WEBHOOK:-/dev/null}" \
    -d "{\"text\":\"DEPLOY SUCCESS: ${ENVIRONMENT} at $(date)\"}" 2>/dev/null || true
