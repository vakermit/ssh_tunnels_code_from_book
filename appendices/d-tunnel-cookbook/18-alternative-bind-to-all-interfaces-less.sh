#!/usr/bin/env bash
# Alternative: bind to all interfaces (less secure)
ssh -g -L 9090:internal-service.corp:80 user@bastion.company.com -N

# Time-limited version (auto-kill after 2 hours):
ssh -L 192.168.1.100:9090:internal-service.corp:80 user@bastion.company.com \
    'sleep 7200' &
TUNNEL_PID=$!
echo "Tunnel will close in 2 hours (PID: $TUNNEL_PID)"
