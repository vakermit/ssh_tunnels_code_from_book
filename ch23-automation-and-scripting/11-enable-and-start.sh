#!/usr/bin/env bash
# Enable and start
systemctl --user enable ssh-tunnel-prod-db
systemctl --user start ssh-tunnel-prod-db
systemctl --user status ssh-tunnel-prod-db

# Enable lingering so user services start at boot (not just at login)
loginctl enable-linger $(whoami)
