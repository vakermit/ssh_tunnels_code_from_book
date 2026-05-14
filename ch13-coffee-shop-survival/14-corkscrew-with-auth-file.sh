#!/usr/bin/env bash
# corkscrew with auth file
# Create ~/.corkscrew-auth with: username:password
Host myserver-authed-proxy
    Hostname your-server.com
    Port 443
    ProxyCommand corkscrew proxy.corp.com 8080 %h %p ~/.corkscrew-auth
