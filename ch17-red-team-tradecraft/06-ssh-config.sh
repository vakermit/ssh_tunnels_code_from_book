#!/usr/bin/env bash
# ~/.ssh/config
Host covert-server
    HostName your-ssh-server.com
    Port 443
    ProxyCommand corkscrew proxy.corp.com 8080 %h %p ~/.ssh/proxyauth

# ~/.ssh/proxyauth (if proxy requires authentication)
username:password
