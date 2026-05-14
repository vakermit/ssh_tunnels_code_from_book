#!/usr/bin/env bash
# Limit to ~10 MB/s (--bwlimit unit is KiB/s by default)
rsync -avz --bwlimit=10000 source/ server:/dest/

# Progressive: fast at night, slow during business hours
#!/bin/bash
HOUR=$(date +%H)
if [ "$HOUR" -ge 22 ] || [ "$HOUR" -lt 6 ]; then
    LIMIT=0       # Unlimited at night
else
    LIMIT=5000    # ~5 MB/s during day
fi
rsync -avz --bwlimit=$LIMIT source/ server:/dest/
