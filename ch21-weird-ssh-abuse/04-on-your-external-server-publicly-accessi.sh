#!/usr/bin/env bash
# On your external server (publicly accessible):
# wstunnel v9+ syntax:
wstunnel server --restrict-to 127.0.0.1:22 ws://[::]:443

# On the restricted client:
wstunnel client -L udp://2222:127.0.0.1:22?tcp ws://your-server.com:443
# Or for plain TCP forwarding:
wstunnel client -L tcp://2222:127.0.0.1:22 ws://your-server.com:443

# Now SSH through the WebSocket tunnel:
ssh -p 2222 user@localhost
