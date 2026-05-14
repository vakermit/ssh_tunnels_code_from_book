#!/usr/bin/env bash
# Create a CA key pair (do this once, guard with your life):
ssh-keygen -t ed25519 -f /etc/ssh/ca_key -C "SSH CA"

# Sign a user's public key, creating a certificate:
ssh-keygen -s /etc/ssh/ca_key \
  -I "alice-workstation-2026" \
  -n alice,alice-admin \
  -V +52w \
  -z 1001 \
  ~/.ssh/id_ed25519.pub

# This creates ~/.ssh/id_ed25519-cert.pub
