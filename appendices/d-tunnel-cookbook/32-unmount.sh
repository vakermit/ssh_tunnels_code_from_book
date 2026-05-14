#!/usr/bin/env bash
# Unmount
# Linux:
fusermount -u ~/mnt/remote-project
# macOS:
umount ~/mnt/remote-project
# Force unmount (if hung):
fusermount -uz ~/mnt/remote-project   # Linux lazy unmount
diskutil unmount force ~/mnt/remote-project  # macOS
