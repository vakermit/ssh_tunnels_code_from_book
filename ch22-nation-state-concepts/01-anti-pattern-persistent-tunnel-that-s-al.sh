#!/usr/bin/env bash
# Anti-pattern: persistent tunnel that's always there "just in case"
autossh -M 0 -N -R 10022:localhost:22 user@c2-server  # Lives forever

# Better: on-demand tunnel with automatic timeout
ssh -o "ConnectTimeout=10" -R 10022:localhost:22 user@c2-server \
    "sleep 600 && kill \$PPID"  # Self-destructs after 10 minutes
