#!/usr/bin/env bash
# First, establish SSH to pivot1:
ssh -D 1080 -L 2222:pivot2-ip:22 user@pivot1

# Now SSH to pivot2 through the forward:
ssh -D 1081 -p 2222 user@localhost

# Chain proxychains:
# /etc/proxychains4.conf:
# strict_chain
# [ProxyList]
# socks5 127.0.0.1 1080
# socks5 127.0.0.1 1081
