#!/usr/bin/env bash
# Generate an ED25519 key:
ssh-keygen -t ed25519 -C "yourname@lab-$(date +%Y%m%d)"
# Use a passphrase! Even for lab exercises, build the habit.

# Examine what was created:
ls -la ~/.ssh/id_ed25519*
file ~/.ssh/id_ed25519
file ~/.ssh/id_ed25519.pub
cat ~/.ssh/id_ed25519.pub
