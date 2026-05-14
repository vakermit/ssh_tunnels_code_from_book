#!/usr/bin/env bash
Host covert-server
    HostName your-ssh-server.com
    Port 443
    ProxyCommand connect-proxy -H proxy.corp.com:8080 %h %p
