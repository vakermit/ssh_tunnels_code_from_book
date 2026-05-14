#!/bin/bash
# smart-connect.sh — try direct, fall back to tunnel

DIRECT_HOST="home.yourdomain.com"
TUNNEL_HOST="vps-ip"
TUNNEL_PORT=2222

if ssh -o ConnectTimeout=5 -o BatchMode=yes "$DIRECT_HOST" exit 2>/dev/null; then
    echo "Direct connection available"
    ssh "$DIRECT_HOST" "$@"
else
    echo "Direct failed, using tunnel fallback"
    ssh -p "$TUNNEL_PORT" "$TUNNEL_HOST" "$@"
fi
