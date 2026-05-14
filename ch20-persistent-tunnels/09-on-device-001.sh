#!/usr/bin/env bash
# On Device-001:
autossh -M 0 -N \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -R 10001:localhost:22 \
    farm-user@tunnel-farm.company.com
