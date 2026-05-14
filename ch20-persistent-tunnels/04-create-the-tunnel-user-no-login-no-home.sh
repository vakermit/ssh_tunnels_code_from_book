#!/usr/bin/env bash
# Create the tunnel user (no login, no home):
sudo useradd -r -s /usr/sbin/nologin tunnel

# Set up key and config directories:
sudo mkdir -p /etc/ssh-tunnels/keys
sudo mkdir -p /var/log/ssh-tunnels
sudo chown tunnel:tunnel /var/log/ssh-tunnels

# Generate a dedicated key for this tunnel:
sudo ssh-keygen -t ed25519 -f /etc/ssh-tunnels/keys/db-tunnel -N "" -C "db-tunnel@$(hostname)"
# Add the public key to the bastion's authorized_keys for tunnel-user

# Enable and start:
sudo systemctl daemon-reload
sudo systemctl enable ssh-tunnel-db
sudo systemctl start ssh-tunnel-db

# Check status:
sudo systemctl status ssh-tunnel-db

# View logs:
sudo journalctl -u ssh-tunnel-db -f
