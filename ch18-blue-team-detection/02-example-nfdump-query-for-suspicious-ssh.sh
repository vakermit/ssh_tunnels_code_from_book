#!/usr/bin/env bash
# Example: nfdump query for suspicious SSH flows
# Find SSH flows lasting more than 4 hours with high byte counts
nfdump -r /var/flow/nfcapd.current \
    -t '2024-01-15 00:00 - 2024-01-15 23:59' \
    'proto tcp and (dst port 22 or src port 22) and duration > 14400 and bytes > 100000000'
