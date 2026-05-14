#!/usr/bin/env bash
# Install
brew install corkscrew    # macOS
apt install corkscrew     # Debian/Ubuntu

# SSH config
# ~/.ssh/config
Host myserver-through-proxy
    Hostname your-server.com
    Port 443
    ProxyCommand corkscrew proxy.hotel.com 8080 %h %p
    User youruser
