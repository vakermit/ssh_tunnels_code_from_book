#!/usr/bin/env bash
ssh-keygen -t ed25519 -f ~/.ssh/tunnel_key -N "" -C "pi-tunnel"
# Copy the public key to your VPS's authorized_keys
