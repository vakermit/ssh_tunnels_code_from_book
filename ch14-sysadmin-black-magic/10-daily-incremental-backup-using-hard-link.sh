#!/usr/bin/env bash
# Daily incremental backup using hard links
# Only changed files are transferred; unchanged files are hard-linked
rsync -avz --delete \
    --link-dest=/backups/daily.1 \
    /important/data/ \
    user@backup-server:/backups/daily.0/

# This creates daily.0 as a full copy, but only new/changed files
# use actual disk space. Hard links to daily.1 for everything else.
