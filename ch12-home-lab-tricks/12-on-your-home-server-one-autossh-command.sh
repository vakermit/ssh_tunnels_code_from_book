#!/usr/bin/env bash
autossh -M 0 -N \
    -R 0.0.0.0:8123:localhost:8123 \
    -R 0.0.0.0:8080:nextcloud-host:443 \
    -R 0.0.0.0:3000:grafana-host:3000 \
    -R 0.0.0.0:2222:localhost:22 \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -i /home/tunnel/.ssh/tunnel_key \
    tunnel@vps-ip
