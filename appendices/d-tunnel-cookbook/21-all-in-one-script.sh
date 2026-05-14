#!/usr/bin/env bash
# All-in-one script:
#!/bin/bash
# tunnel-udp.sh — Tunnel UDP port through SSH
REMOTE_HOST="user@server"
LOCAL_UDP_PORT=1053
RELAY_TCP_PORT=5353
TARGET_HOST="8.8.8.8"
TARGET_UDP_PORT=53

# Remote: TCP listener → UDP target
ssh -f "$REMOTE_HOST" \
    "socat TCP-LISTEN:$RELAY_TCP_PORT,fork,reuseaddr \
    UDP:$TARGET_HOST:$TARGET_UDP_PORT"

# SSH: TCP tunnel
ssh -f -N -L $RELAY_TCP_PORT:localhost:$RELAY_TCP_PORT "$REMOTE_HOST"

# Local: UDP listener → TCP tunnel
socat UDP-LISTEN:$LOCAL_UDP_PORT,fork,reuseaddr TCP:127.0.0.1:$RELAY_TCP_PORT &

echo "UDP tunnel active: localhost:$LOCAL_UDP_PORT → \
$TARGET_HOST:$TARGET_UDP_PORT"
