#!/usr/bin/env bash
# ~/.ssh/config
Host external
    HostName my-server.example.com
    Port 443  # Must be a port the proxy allows CONNECT to
    ProxyCommand corkscrew proxy.corporate.com 8080 %h %p ~/.ssh/proxy-auth
    User myuser

# ~/.ssh/proxy-auth (if proxy requires authentication):
username:password
