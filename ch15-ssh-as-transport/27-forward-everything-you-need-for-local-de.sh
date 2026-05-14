#!/usr/bin/env bash
# Forward everything you need for local development
ssh -L 5432:db.internal:5432 \       # PostgreSQL
    -L 6379:redis.internal:6379 \    # Redis
    -L 9200:elastic.internal:9200 \  # Elasticsearch
    -L 8500:consul.internal:8500 \   # Consul
    -N bastion-dev

# Your local app connects to localhost for all services
# No VPN needed, no network config changes
