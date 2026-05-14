#!/usr/bin/env bash
# /etc/ssh-tunnels/conf/prod-db-primary.env
TUNNEL_HOST=bastion-1.company.com
TUNNEL_USER=tunnel-user
TUNNEL_OPTS=-L 127.0.0.1:15432:db.production.internal:5432

# /etc/ssh-tunnels/conf/prod-db-secondary.env
TUNNEL_HOST=bastion-2.company.com
TUNNEL_USER=tunnel-user
TUNNEL_OPTS=-L 127.0.0.1:15433:db.production.internal:5432
