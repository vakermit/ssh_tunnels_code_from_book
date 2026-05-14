#!/usr/bin/env bash
# /etc/stunnel/stunnel.conf (client side)
[ssh-tunnel]
client = yes
accept = 127.0.0.1:2222
connect = your-server:443

# Then SSH to localhost:2222
ssh -p 2222 localhost
