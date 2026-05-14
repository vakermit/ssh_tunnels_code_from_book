#!/bin/bash
# /usr/local/bin/ssh-cron-wrapper
# A proper wrapper for SSH commands in cron

set -euo pipefail

LOGFILE="/var/log/ssh-cron.log"
SSH_KEY="/home/automation/.ssh/cron_key"
REMOTE_USER="automation"
REMOTE_HOST="$1"
shift
REMOTE_CMD="$@"

log() { echo "[$(date '+%Y-%m-%d %H:%M:%S')] $*" >> "$LOGFILE"; }

log "START: ${REMOTE_HOST}: ${REMOTE_CMD}"

OUTPUT=$(ssh -i "$SSH_KEY" \
    -o BatchMode=yes \
    -o ConnectTimeout=10 \
    -o ServerAliveInterval=30 \
    -o ServerAliveCountMax=3 \
    "${REMOTE_USER}@${REMOTE_HOST}" \
    "${REMOTE_CMD}" 2>&1) || {
    log "FAIL: ${REMOTE_HOST}: exit code $?"
    log "OUTPUT: ${OUTPUT}"
    # Alert (email, Slack, PagerDuty)
    echo "SSH cron job failed: ${REMOTE_HOST}: ${REMOTE_CMD}" | \
        mail -s "SSH CRON FAILURE" alerts@company.com
    exit 1
}

log "SUCCESS: ${REMOTE_HOST}: ${REMOTE_CMD}"
log "OUTPUT: ${OUTPUT}"
