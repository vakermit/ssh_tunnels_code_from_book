#!/usr/bin/env bash
# Install SSHFS
# macOS: brew install macfuse && brew install sshfs
# Linux: apt install sshfs

# Create mount point
mkdir -p ~/mnt/remote-project

# Mount remote directory
sshfs user@server:/opt/project ~/mnt/remote-project \
    -o reconnect \
    -o ServerAliveInterval=15 \
    -o ServerAliveCountMax=3 \
    -o cache=yes \
    -o kernel_cache \
    -o compression=yes

# Mount through jump host
sshfs user@internal:/opt/project ~/mnt/remote-project \
    -o ssh_command='ssh -J user@bastion' \
    -o reconnect
