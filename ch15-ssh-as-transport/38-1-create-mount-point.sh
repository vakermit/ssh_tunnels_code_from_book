#!/usr/bin/env bash
# 1. Create mount point
mkdir -p ~/mnt/remote-dev

# 2. Mount with performance options
sshfs user@server:/var/www/app ~/mnt/remote-dev \
    -o cache=yes \
    -o kernel_cache \
    -o reconnect \
    -o ServerAliveInterval=15

# 3. Open in your editor
code ~/mnt/remote-dev
# OR
vim ~/mnt/remote-dev/index.html

# 4. Test file operations
ls -la ~/mnt/remote-dev/
touch ~/mnt/remote-dev/test-file
cat ~/mnt/remote-dev/config.yml

# 5. Unmount
fusermount -u ~/mnt/remote-dev  # Linux
umount ~/mnt/remote-dev          # macOS
