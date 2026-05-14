#!/usr/bin/env bash
# Create SOCKS5 proxy through the jump host
ssh -D 1080 -N -f user@jumphost.company.com
