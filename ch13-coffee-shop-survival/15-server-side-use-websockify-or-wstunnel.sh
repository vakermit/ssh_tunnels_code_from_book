#!/usr/bin/env bash
# Server side: use websockify or wstunnel
wstunnel server --restrict-to localhost:22 wss://0.0.0.0:443

# Client side
# ~/.ssh/config
Host myserver-websocket
    Hostname your-server.com
    ProxyCommand wstunnel client -L stdio:%h:%p wss://your-server.com:443
    User youruser
