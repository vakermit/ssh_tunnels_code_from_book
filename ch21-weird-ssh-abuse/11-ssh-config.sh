#!/usr/bin/env bash
# ~/.ssh/config  
Host external
    HostName my-server.example.com
    Port 443
    ProxyCommand connect-proxy -H proxy.corporate.com:8080 %h %p
    User myuser
