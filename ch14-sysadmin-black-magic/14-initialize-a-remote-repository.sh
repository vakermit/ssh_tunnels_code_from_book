#!/usr/bin/env bash
# Initialize a remote repository
borg init --encryption=repokey-blake2 user@backup-server:/backups/myhost

# Create a backup
borg create --progress --stats \
    user@backup-server:/backups/myhost::'{hostname}-{now}' \
    /etc /home /var/www \
    --exclude '/home/*/.cache'

# List backups
borg list user@backup-server:/backups/myhost

# Restore a specific archive
borg extract user@backup-server:/backups/myhost::myhost-2024-01-15T03:00:00
