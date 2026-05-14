#!/usr/bin/env bash
# Option 1: SSH tunnel your DNS queries to a trusted resolver on your server
ssh -L 5353:8.8.8.8:53 -N -f user@your-server.com
# Then configure your system to use 127.0.0.1:5353 for DNS
# (This is a local forward — different from the SOCKS approach)

# Option 2: Run a local DNS resolver that forwards over the tunnel
# Using dnsmasq:
# /etc/dnsmasq.conf
# server=127.0.0.1#5353
# listen-address=127.0.0.1
