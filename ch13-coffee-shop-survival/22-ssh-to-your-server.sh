#!/usr/bin/env bash
# SSH to your server
ssh root@your-server-ip

# Add port 443 to SSH
echo "Port 443" >> /etc/ssh/sshd_config
systemctl restart sshd

# Verify from your laptop
ssh -p 443 root@your-server-ip "hostname"
