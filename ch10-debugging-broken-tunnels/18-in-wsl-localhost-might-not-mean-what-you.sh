#!/usr/bin/env bash
# In WSL, localhost might not mean what you think:
# WSL2 runs in a VM with its own IP
# localhost inside WSL ≠ localhost on Windows

# To access a WSL tunnel from Windows apps:
# Option 1: Bind to WSL's IP
ip addr show eth0  # Find WSL's IP
ssh -L 0.0.0.0:5432:db:5432 bastion

# Option 2: Use Windows OpenSSH instead of WSL's
