#!/usr/bin/env bash
# Tunnel Home Assistant's web interface
autossh -M 0 -N \
    -R 0.0.0.0:8123:localhost:8123 \
    -o "ServerAliveInterval 30" \
    -i ~/.ssh/tunnel_key \
    tunnel@vps
