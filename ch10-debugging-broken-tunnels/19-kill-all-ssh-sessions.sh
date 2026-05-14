#!/usr/bin/env bash
# Kill all SSH sessions:
pkill -f "ssh.*-L"
pkill -f "ssh.*-R"
pkill -f "ssh.*-D"

# Clear ControlMaster sockets (multiplexed connections can get stale):
rm -f ~/.ssh/sockets/*

# Remove the problematic known_hosts entry:
ssh-keygen -R problematic-host

# Try with maximum isolation (no config, no agent):
SSH_AUTH_SOCK="" ssh -F /dev/null -v -L 5432:db:5432 user@host
