#!/usr/bin/env bash
# On the VPS
# Create a non-root user for tunnel management
adduser tunnel --disabled-password
mkdir -p /home/tunnel/.ssh
chmod 700 /home/tunnel/.ssh

# Generate an SSH key on your HOME SERVER (not the VPS)
# Then put the public key on the VPS:
echo "ssh-ed25519 AAAA... homeserver-tunnel" >> /home/tunnel/.ssh/authorized_keys
chmod 600 /home/tunnel/.ssh/authorized_keys
chown -R tunnel:tunnel /home/tunnel/.ssh
