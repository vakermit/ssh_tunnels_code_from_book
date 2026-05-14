#!/usr/bin/env bash
# Enable lingering (service runs even when not logged in)
loginctl enable-linger $USER

# Enable and start
systemctl --user daemon-reload
systemctl --user enable --now ssh-tunnel-db.service

# Check status
systemctl --user status ssh-tunnel-db.service
