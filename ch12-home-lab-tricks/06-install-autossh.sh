#!/usr/bin/env bash
# Install autossh
sudo apt install autossh

# Test manually first
autossh -M 0 \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -o "ExitOnForwardFailure yes" \
    -o "StrictHostKeyChecking accept-new" \
    -N -R 0.0.0.0:2222:localhost:22 \
    -i /home/pi/.ssh/tunnel_key \
    tunnel@your-vps-ip
