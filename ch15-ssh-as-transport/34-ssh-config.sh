#!/usr/bin/env bash
# ~/.ssh/config
Host internal-db
    Hostname 10.0.5.20
    User dbadmin
    ProxyJump bastion1,bastion2
    LocalForward 5432 localhost:5432
    LocalForward 6379 localhost:6379

# All tools that use these forwarded ports benefit automatically:
# psql, redis-cli, pgAdmin, DBeaver — all reach internal services
# through the multi-hop tunnel transparently
