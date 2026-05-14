#!/usr/bin/env bash
# Without proxy — shows coffee shop's IP
curl ifconfig.me

# With proxy — should show your server's IP
curl --socks5-hostname localhost:1080 ifconfig.me
