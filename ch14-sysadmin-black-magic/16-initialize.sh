#!/usr/bin/env bash
# Initialize
restic init --repo sftp:user@backup-server:/backups/restic-myhost

# Backup
restic backup --repo sftp:user@backup-server:/backups/restic-myhost \
    /etc /home /var/www

# Snapshots
restic snapshots --repo sftp:user@backup-server:/backups/restic-myhost

# Restore
restic restore latest --repo sftp:user@backup-server:/backups/restic-myhost \
    --target /restore/
