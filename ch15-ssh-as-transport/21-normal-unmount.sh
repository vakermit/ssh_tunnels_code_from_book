#!/usr/bin/env bash
# Normal unmount
fusermount -u ~/mnt/remote-app    # Linux
umount ~/mnt/remote-app            # macOS

# Force unmount (when the connection died)
fusermount -uz ~/mnt/remote-app   # Linux (lazy unmount)
diskutil unmount force ~/mnt/remote-app  # macOS
