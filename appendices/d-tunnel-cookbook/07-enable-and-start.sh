#!/usr/bin/env bash
# Enable and start
sudo systemctl daemon-reload
sudo systemctl enable --now ssh-tunnel.service
