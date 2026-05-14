#!/usr/bin/env bash
# Execute a complex script remotely
ssh user@server << 'REMOTE_SCRIPT'
#!/bin/bash
set -euo pipefail

echo "=== Server Health Check ==="
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime)"
echo "Disk Usage:"
df -h | grep -v tmpfs
echo "Memory:"
free -m
echo "Top 5 CPU processes:"
ps aux --sort=-%cpu | head -6
echo "Failed services:"
systemctl --failed
REMOTE_SCRIPT
