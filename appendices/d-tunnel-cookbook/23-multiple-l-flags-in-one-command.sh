#!/usr/bin/env bash
# Multiple -L flags in one command
ssh -N \
    -L 5433:db.internal:5432 \
    -L 6380:redis.internal:6379 \
    -L 8080:admin.internal:80 \
    -L 9090:prometheus.internal:9090 \
    -L 3001:grafana.internal:3000 \
    user@bastion.company.com
