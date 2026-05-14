#!/usr/bin/env bash
# Install
apt install connect-proxy

# SSH config
Host myserver-proxy
    Hostname your-server.com
    Port 443
    ProxyCommand connect-proxy -H proxy.network.com:3128 %h %p
    User youruser
