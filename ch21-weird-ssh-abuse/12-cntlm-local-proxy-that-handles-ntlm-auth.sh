#!/usr/bin/env bash
# cntlm: Local proxy that handles NTLM auth
# /etc/cntlm.conf:
Username    your.username
Domain      CORPORATE
Proxy       proxy.corporate.com:8080
Listen      127.0.0.1:3128

# Start cntlm:
cntlm -v

# Now point SSH through cntlm (which handles NTLM to the real proxy):
# ~/.ssh/config
Host external
    ProxyCommand corkscrew 127.0.0.1 3128 %h %p
