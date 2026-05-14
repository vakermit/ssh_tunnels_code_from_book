#!/usr/bin/env bash
# Terminal 1: SOCKS proxy to Pivot1
ssh -D 1080 user@pivot1

# Terminal 2: Through the first SOCKS, SSH to Pivot2 and create another SOCKS
proxychains4 ssh -D 1081 user2@10.10.20.15

# Now use the second SOCKS proxy directly (it already exits from pivot2):
# /etc/proxychains4.conf
# strict_chain
# [ProxyList]
# socks5 127.0.0.1 1081
