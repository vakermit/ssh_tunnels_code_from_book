#!/usr/bin/env bash
# From your attacker machine:
ssh -D 9050 -L 2222:172.16.1.50:22 webdev@10.10.10.100

# -D 9050: SOCKS proxy for scanning the 172.16.1.0/24 network
# -L 2222:172.16.1.50:22: Forward to App Server's SSH for the next hop
