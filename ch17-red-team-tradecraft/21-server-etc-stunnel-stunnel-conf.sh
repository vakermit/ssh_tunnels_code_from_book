#!/usr/bin/env bash
# Server: /etc/stunnel/stunnel.conf
[ssh-tls]
accept = 0.0.0.0:443
connect = 127.0.0.1:22
cert = /etc/letsencrypt/live/yourhost.com/fullchain.pem
key = /etc/letsencrypt/live/yourhost.com/privkey.pem

# Client: ~/.ssh/config
Host covert-host
    HostName yourhost.com
    ProxyCommand stunnel3 -c -r yourhost.com:443
