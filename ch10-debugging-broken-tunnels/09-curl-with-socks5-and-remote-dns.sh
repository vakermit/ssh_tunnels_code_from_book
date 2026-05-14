#!/usr/bin/env bash
# curl with SOCKS5 and remote DNS:
curl --socks5-hostname localhost:1080 http://internal-app.corp:8080

# Note: --socks5 resolves DNS locally
#       --socks5-hostname resolves DNS on the proxy (what you usually want)
