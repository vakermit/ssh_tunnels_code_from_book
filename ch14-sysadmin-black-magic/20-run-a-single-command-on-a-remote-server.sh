#!/usr/bin/env bash
# Run a single command on a remote server
ssh server "uptime"

# Run multiple commands
ssh server "df -h && free -m && systemctl status nginx"

# Run a command that needs quotes (escape carefully)
ssh server "grep 'error' /var/log/app.log | tail -20"
