#!/usr/bin/env bash
# Install
pip install parallel-ssh
# Or the C version:
# apt install pssh  (Debian/Ubuntu)
# brew install pssh (macOS)

# Run a command across all hosts in a file
pssh -h hosts.txt -l deploy -i "df -h / | tail -1"

# With a timeout and parallel limit
pssh -h hosts.txt -l deploy -t 30 -p 50 -i "systemctl status nginx"

# Copy a file to all hosts
pscp -h hosts.txt -l deploy local-file.txt /tmp/remote-file.txt

# Run with inline host list
pssh -H "web1 web2 web3 web4" -l deploy -i "uptime"
