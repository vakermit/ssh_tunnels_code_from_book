#!/usr/bin/env bash
# Find an entry:
ssh-keygen -F server.example.com

# Remove an entry (when a server's key legitimately changed):
ssh-keygen -R server.example.com

# Remove entries for a specific IP:
ssh-keygen -R 203.0.113.42
