#!/usr/bin/env bash
autossh -M 0 -N \
    -R 0.0.0.0:8096:localhost:8096 \
    -i ~/.ssh/tunnel_key \
    tunnel@vps
