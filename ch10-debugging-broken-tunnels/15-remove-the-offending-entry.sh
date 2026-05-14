#!/usr/bin/env bash
# Remove the offending entry:
ssh-keygen -R hostname
ssh-keygen -R [hostname]:port   # If non-standard port
ssh-keygen -R ip_address

# Or edit manually:
# The error message tells you the line number:
# "Offending key in /home/user/.ssh/known_hosts:47"
sed -i '47d' ~/.ssh/known_hosts
