#!/usr/bin/env bash
# The old way (monitoring port):
autossh -M 20000 -N -L 5432:db.internal:5432 user@bastion

# The modern way (no monitoring port, use SSH keepalives):
autossh -M 0 -N \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -L 5432:db.internal:5432 \
    user@bastion
