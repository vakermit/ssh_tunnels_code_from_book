#!/usr/bin/env bash
# Prerequisites: You need a domain with NS records pointing to your server
# Example: Set t.example.com NS record to point to your-server-ip

# Server side:
sudo iodined -f -c -P supersecretpassword 10.53.0.1/24 t.example.com
# -f: foreground
# -c: disable client IP checks
# 10.53.0.1/24: tunnel network range
# t.example.com: your tunnel domain

# Client side:
sudo iodine -f -P supersecretpassword t.example.com
# Creates tun0 with an IP in the 10.53.0.0/24 range

# Now SSH through the DNS tunnel:
ssh user@10.53.0.1
