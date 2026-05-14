#!/bin/bash
# wake-and-connect.sh — Wake the server, wait, then connect

PI_HOST="vps-ip"  # Through the tunnel
PI_PORT=2222
SERVER_MAC="AA:BB:CC:DD:EE:FF"
SERVER_HOST="192.168.1.50"

echo "Sending WOL packet through Pi..."
ssh -p "$PI_PORT" "$PI_HOST" "wakeonlan $SERVER_MAC"

echo "Waiting for server to boot..."
for i in $(seq 1 30); do
    if ssh -p "$PI_PORT" "$PI_HOST" "nc -z $SERVER_HOST 22" 2>/dev/null; then
        echo "Server is up! Connecting..."
        ssh -J "$PI_HOST:$PI_PORT" "user@$SERVER_HOST"
        exit 0
    fi
    sleep 2
done

echo "Server didn't come up in 60 seconds. Check power/WOL settings."
exit 1
