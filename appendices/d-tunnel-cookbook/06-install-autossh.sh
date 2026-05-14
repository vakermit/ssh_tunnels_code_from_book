#!/usr/bin/env bash
# Install autossh
sudo apt install autossh

# Create dedicated user and key (no passphrase for automation)
sudo useradd -r -m -s /bin/bash tunneluser
sudo -u tunneluser ssh-keygen -t ed25519 -f /home/tunneluser/.ssh/id_tunnel -N ""
# Copy public key to VPS authorized_keys
