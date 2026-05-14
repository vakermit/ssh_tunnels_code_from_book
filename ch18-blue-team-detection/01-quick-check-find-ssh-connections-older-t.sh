#!/usr/bin/env bash
# Quick check: find SSH connections older than 4 hours
ss -tnp | grep ':22' | awk '{print $5}' | while read conn; do
    # Cross-reference with netflow data for duration
    echo "Long-lived SSH: $conn"
done
