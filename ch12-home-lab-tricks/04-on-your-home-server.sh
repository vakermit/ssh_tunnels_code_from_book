#!/usr/bin/env bash
# On your home server
ssh -R 0.0.0.0:8443:localhost:8123 \
    -N -o ServerAliveInterval=30 \
    -o ExitOnForwardFailure=yes \
    -i ~/.ssh/tunnel_key \
    tunnel@your-vps-ip
