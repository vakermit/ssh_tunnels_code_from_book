#!/bin/bash
# tunnel-with-cert-renewal.sh
# Maintains a persistent tunnel with automatic certificate renewal

TUNNEL_HOST="bastion.corp.com"
LOCAL_PORT=5432
REMOTE_TARGET="db.internal:5432"
CERT_TTL="1h"
RENEW_BEFORE=300  # Renew 5 minutes before expiry

renew_cert() {
    step ssh certificate "$(whoami)@corp.com" ~/.ssh/id_ed25519 \
        --principal "$(whoami)" \
        --not-after "${CERT_TTL}" \
        --force
}

while true; do
    # Get a fresh certificate
    renew_cert

    # Establish tunnel (will die when cert expires)
    ssh -N -L "${LOCAL_PORT}:${REMOTE_TARGET}" \
        -o CertificateFile=~/.ssh/id_ed25519-cert.pub \
        -o ServerAliveInterval=30 \
        "$(whoami)@${TUNNEL_HOST}" &
    SSH_PID=$!

    # Sleep until renewal time
    sleep $(( $(echo "${CERT_TTL}" | sed 's/h//' ) * 3600 - RENEW_BEFORE ))

    # Kill the old tunnel and loop
    kill ${SSH_PID} 2>/dev/null
    wait ${SSH_PID} 2>/dev/null
done
