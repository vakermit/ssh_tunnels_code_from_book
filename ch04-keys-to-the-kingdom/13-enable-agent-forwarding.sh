#!/usr/bin/env bash
# Enable agent forwarding:
ssh -A user@serverA

# Now on serverA, you can SSH to serverB using YOUR keys:
[serverA]$ ssh user@serverB   # Uses your local key via forwarded agent
