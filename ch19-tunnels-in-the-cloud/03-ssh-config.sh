#!/usr/bin/env bash
# ~/.ssh/config
Host bastion-prod
    HostName 54.x.x.x  # Elastic IP on the bastion
    User ec2-user
    IdentityFile ~/.ssh/prod-bastion.pem
    
Host prod-db
    HostName prod-rds.cluster-abc123.us-east-1.rds.amazonaws.com
    LocalForward 15432 prod-rds.cluster-abc123.us-east-1.rds.amazonaws.com:5432
    ProxyJump bastion-prod
    User ec2-user
    IdentityFile ~/.ssh/prod-app.pem

Host prod-redis
    HostName 10.0.2.50
    LocalForward 16379 prod-redis.abc123.0001.use1.cache.amazonaws.com:6379
    ProxyJump bastion-prod
    User ec2-user
    IdentityFile ~/.ssh/prod-app.pem
