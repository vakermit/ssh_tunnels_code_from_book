#!/usr/bin/env bash
# Look at your known_hosts file:
cat ~/.ssh/known_hosts

# Count how many hosts you've connected to:
wc -l ~/.ssh/known_hosts

# Check if a specific host is known:
ssh-keygen -F server.example.com
