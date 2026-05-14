#!/bin/bash
# dev-tunnel-up.sh — one command to connect everything

SERVER="bastion.company-internal.com"

echo "[*] Starting development transport layer..."

# Establish the master connection with the first forward
ssh -L 5432:db.internal:5432 -N -f -o ControlMaster=yes \
    -o ControlPath=/tmp/dev-transport "$SERVER"
echo "[+] PostgreSQL: localhost:5432"

# Add subsequent forwards to the existing master connection
ssh -S /tmp/dev-transport -O forward -L 6379:redis.internal:6379 "$SERVER"
echo "[+] Redis: localhost:6379"

ssh -S /tmp/dev-transport -O forward -L 8080:api.internal:443 "$SERVER"
echo "[+] API: https://localhost:8080"

ssh -S /tmp/dev-transport -O forward -D 1080 "$SERVER"
echo "[+] SOCKS proxy: localhost:1080"

echo "[*] All tunnels active. Kill with: ssh -S /tmp/dev-transport -O exit $SERVER"
