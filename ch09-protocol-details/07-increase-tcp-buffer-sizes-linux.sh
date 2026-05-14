#!/usr/bin/env bash
# Increase TCP buffer sizes (Linux):
sysctl -w net.core.rmem_max=16777216
sysctl -w net.core.wmem_max=16777216

# Use a fast cipher:
ssh -c aes128-gcm@openssh.com -L 9000:target:9000 server

# Or if you're not worried about cutting-edge security:
ssh -c aes128-ctr -L 9000:target:9000 server
