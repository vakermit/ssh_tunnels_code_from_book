#!/usr/bin/env bash
# /etc/ssh/sshd_config
Port 22
Port 443

# Restart sshd
systemctl restart sshd
