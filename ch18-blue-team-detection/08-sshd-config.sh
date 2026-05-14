#!/usr/bin/env bash
# sshd_config
PermitTunnel no          # Default - no tun/tap
PermitTunnel yes         # Allow both point-to-point and ethernet
PermitTunnel point-to-point  # Only layer 3
PermitTunnel ethernet    # Only layer 2
