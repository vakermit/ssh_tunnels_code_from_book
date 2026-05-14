#!/usr/bin/env bash
# Install (provides the 'pssh' command on Linux; 'parallel-ssh' on macOS via brew)
pip install parallel-ssh
# Or: apt install pssh

# Run on all hosts
pssh -h server-list.txt -l admin -t 30 "systemctl status nginx"

# Collect output
pssh -h server-list.txt -l admin -o /tmp/outputs/ "cat /etc/os-release"
# Each server's output goes to /tmp/outputs/<hostname>
