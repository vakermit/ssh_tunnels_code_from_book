#!/usr/bin/env bash
# 1. Store your server's IP in /etc/hosts (bypass DNS)
echo "203.0.113.50 tunnel-server" >> /etc/hosts

# 2. Install corkscrew and wstunnel
brew install corkscrew
brew install wstunnel

# 3. Pre-configure SSH config with multiple methods
cat >> ~/.ssh/config << 'EOF'

# === TRAVEL TUNNEL CONFIGS ===

# Standard — try this first
Host tunnel-direct
    Hostname tunnel-server
    Port 443
    User tunnel
    DynamicForward 1080
    ServerAliveInterval 30
    ServerAliveCountMax 3

# Through HTTP proxy — for corporate networks
Host tunnel-proxy
    Hostname tunnel-server
    Port 443
    User tunnel
    ProxyCommand corkscrew PROXY_HOST PROXY_PORT %h %p
    DynamicForward 1080

# WebSocket — last resort for DPI-heavy networks
Host tunnel-ws
    Hostname tunnel-server
    User tunnel
    ProxyCommand wstunnel client -L stdio:%h:%p wss://tunnel-server:443
    DynamicForward 1080
EOF

# 4. Pre-accept the host key (so you don't get prompted on a weird network)
ssh-keyscan -p 443 tunnel-server >> ~/.ssh/known_hosts
