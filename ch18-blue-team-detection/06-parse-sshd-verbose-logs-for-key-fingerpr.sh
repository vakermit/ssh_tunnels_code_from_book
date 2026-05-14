#!/usr/bin/env bash
# Parse sshd verbose logs for key fingerprints
grep "Found matching" /var/log/auth.log | \
    awk '{print $NF}' | sort | uniq -c | sort -rn
