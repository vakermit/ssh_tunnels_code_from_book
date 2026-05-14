#!/usr/bin/env bash
Host covert-server
    HostName your-ssh-server.com
    Port 443
    ProxyCommand ncat --proxy proxy.corp.com:8080 --proxy-type http %h %p
