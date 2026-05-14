#!/usr/bin/env bash
# Enable compression for a specific connection:
ssh -C user@server

# Or in ~/.ssh/config:
Host slow-server
    Compression yes
