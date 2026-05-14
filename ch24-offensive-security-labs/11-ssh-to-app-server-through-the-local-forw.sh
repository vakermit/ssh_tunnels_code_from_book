#!/usr/bin/env bash
# SSH to app server through the local forward
ssh -D 9051 -L 3333:172.16.2.10:5432 appuser@localhost -p 2222

# Now you have:
# SOCKS proxy on 9050 → 172.16.1.0/24 network
# SOCKS proxy on 9051 → 172.16.2.0/24 network
# Local forward 3333 → DB Server PostgreSQL
