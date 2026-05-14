#!/usr/bin/env bash
# On the Plex server, tunnel the web interface
autossh -M 0 -N \
    -R 0.0.0.0:32400:localhost:32400 \
    -o "ServerAliveInterval 30" \
    -i ~/.ssh/tunnel_key \
    tunnel@vps
