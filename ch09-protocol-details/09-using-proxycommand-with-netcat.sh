#!/usr/bin/env bash
# Using ProxyCommand with netcat:
ssh -o ProxyCommand="nc -X connect -x proxy.corp.com:8080 %h %p" server.example.com

# Or with corkscrew:
ssh -o ProxyCommand="corkscrew proxy.corp.com 8080 %h %p" server.example.com

# In ssh_config:
Host server
    HostName server.example.com
    ProxyCommand nc -X connect -x proxy.corp.com:8080 %h %p
