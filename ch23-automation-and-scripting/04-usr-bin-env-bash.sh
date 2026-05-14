#!/usr/bin/env bash
# reconnecting-tunnel.sh — Self-healing SSH tunnel with exponential backoff

REMOTE_HOST="bastion.example.com"
LOCAL_PORT=8443
REMOTE_TARGET="internal-app:443"
MAX_BACKOFF=300
LOG_FILE="/tmp/tunnel-reconnect.log"

backoff=1

while true; do
    echo "[$(date)] Establishing tunnel..." >> "${LOG_FILE}"
    
    ssh -N -L "${LOCAL_PORT}:${REMOTE_TARGET}" \
        -o ServerAliveInterval=15 \
        -o ServerAliveCountMax=3 \
        -o ExitOnForwardFailure=yes \
        -o ConnectTimeout=10 \
        "${REMOTE_HOST}" 2>> "${LOG_FILE}"
    
    exit_code=$?
    echo "[$(date)] Tunnel died (exit code: ${exit_code})" >> "${LOG_FILE}"
    
    if (( exit_code == 255 )); then
        # Connection refused or network error — back off
        echo "[$(date)] Backing off ${backoff}s..." >> "${LOG_FILE}"
        sleep "${backoff}"
        backoff=$(( backoff * 2 ))
        (( backoff > MAX_BACKOFF )) && backoff=${MAX_BACKOFF}
    else
        # Clean exit or auth error — reset backoff
        backoff=1
        sleep 2
    fi
done
