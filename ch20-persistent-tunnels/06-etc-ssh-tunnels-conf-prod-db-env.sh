#!/usr/bin/env bash
# /etc/ssh-tunnels/conf/prod-db.env
TUNNEL_HOST=bastion.company.com
TUNNEL_USER=tunnel-user
TUNNEL_OPTS=-L 127.0.0.1:5432:db.production.internal:5432

# /etc/ssh-tunnels/conf/prod-redis.env
TUNNEL_HOST=bastion.company.com
TUNNEL_USER=tunnel-user
TUNNEL_OPTS=-L 127.0.0.1:6379:redis.production.internal:6379

# /etc/ssh-tunnels/conf/staging-all.env
TUNNEL_HOST=bastion-staging.company.com
TUNNEL_USER=tunnel-user
TUNNEL_OPTS=-L 127.0.0.1:15432:db.staging.internal:5432 -L 127.0.0.1:16379:redis.staging.internal:6379
