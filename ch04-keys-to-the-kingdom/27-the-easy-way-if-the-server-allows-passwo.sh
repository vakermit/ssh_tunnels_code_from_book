#!/usr/bin/env bash
# The easy way (if the server allows password auth):
ssh-copy-id -i ~/.ssh/id_ed25519.pub user@server

# The manual way (if you need to understand what's happening):
cat ~/.ssh/id_ed25519.pub | ssh user@server 'mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys'

# Verify it works (should not prompt for password):
ssh -i ~/.ssh/id_ed25519 user@server whoami
