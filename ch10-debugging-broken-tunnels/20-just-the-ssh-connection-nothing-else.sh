#!/usr/bin/env bash
# Just the SSH connection, nothing else:
ssh user@host

# If that works, add a simple forward:
ssh -L 9999:localhost:22 user@host
# (Forwarding SSH back to itself — if this doesn't work, forwarding is disabled)

# If that works, try your actual destination:
ssh -L 9999:actual-dest:actual-port user@host
