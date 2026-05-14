#!/usr/bin/env bash
# Server side with TLS (wstunnel v9+):
wstunnel server --restrict-to 127.0.0.1:22 wss://[::]:443 \
    --tls-certificate /etc/letsencrypt/live/tunnel.example.com/fullchain.pem \
    --tls-private-key /etc/letsencrypt/live/tunnel.example.com/privkey.pem

# Client side:
wstunnel client -L tcp://2222:127.0.0.1:22 wss://tunnel.example.com:443
