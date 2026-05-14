#!/usr/bin/env bash
# Standard rsync over SSH
rsync -avz --progress source/ user@server:/destination/

# Breakdown:
# -a = archive mode (preserves permissions, timestamps, symlinks, etc.)
# -v = verbose
# -z = compress during transfer
# --progress = show transfer progress
