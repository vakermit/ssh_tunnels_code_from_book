#!/usr/bin/env bash
# ~/.ssh/config

Host db-tunnel
    HostName bastion.company.com
    User deploy
    IdentityFile ~/.ssh/id_ed25519_work
    LocalForward 15432 pg-primary.internal:5432
    LocalForward 15433 pg-replica.internal:5432
    LocalForward 16379 redis.internal:6379
    LocalForward 13306 mysql.internal:3306
    # Keep alive and background
    ServerAliveInterval 30
    ServerAliveCountMax 3
    RequestTTY no
    ExitOnForwardFailure yes
