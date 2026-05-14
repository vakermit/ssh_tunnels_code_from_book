#!/usr/bin/env bash
# Limit to ~5 MB/s (useful for not saturating production links)
# Note: --bwlimit is in KiB/s by default
rsync -avz --bwlimit=5000 source/ user@server:/dest/

# Transfer during off-hours with nice + ionice
nice -n 19 ionice -c 3 rsync -avz --bwlimit=10m \
    /var/log/ user@log-server:/archive/logs/
