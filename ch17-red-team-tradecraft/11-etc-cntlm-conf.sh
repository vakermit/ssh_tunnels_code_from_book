#!/usr/bin/env bash
# /etc/cntlm.conf
Username    your-domain-user
Domain      CORP
Password    (use cntlm -H to generate a hash)
Proxy       proxy.corp.com:8080
NoProxy     localhost, 127.0.0.*, 10.*
Listen      3128

# Start cntlm
cntlm -c /etc/cntlm.conf

# SSH through it
ssh -o ProxyCommand="corkscrew 127.0.0.1 3128 %h %p" user@your-server
