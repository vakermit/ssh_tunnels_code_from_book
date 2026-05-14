#!/usr/bin/env bash
# Server side: wstunnel (v9+ syntax)
wstunnel server --restrict-to 127.0.0.1:22 wss://[::]:443

# Client side:
Host covert-host
    ProxyCommand wstunnel client -L stdio://127.0.0.1:22 wss://yourhost.com:443
