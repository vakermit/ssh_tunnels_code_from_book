#!/bin/bash
# /usr/local/bin/tunnel-with-backoff.sh

MAX_BACKOFF=300  # Cap at 5 minutes
BACKOFF=5        # Start at 5 seconds
MULTIPLIER=2

while true; do
    echo "$(date): Starting tunnel (backoff: ${BACKOFF}s)"
    
    autossh -M 0 -N \
        -o "ServerAliveInterval 30" \
        -o "ServerAliveCountMax 3" \
        -o "ExitOnForwardFailure yes" \
        -i /etc/ssh-tunnels/keys/prod-db \
        -L 127.0.0.1:5432:db.internal:5432 \
        tunnel-user@bastion.company.com
    
    EXIT_CODE=$?
    echo "$(date): Tunnel exited with code $EXIT_CODE"
    
    if [ $EXIT_CODE -eq 0 ]; then
        # Clean exit — reset backoff
        BACKOFF=5
    else
        # Error exit — increase backoff
        BACKOFF=$((BACKOFF * MULTIPLIER))
        [ $BACKOFF -gt $MAX_BACKOFF ] && BACKOFF=$MAX_BACKOFF
    fi
    
    echo "$(date): Waiting ${BACKOFF}s before retry..."
    sleep $BACKOFF
done
