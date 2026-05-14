#!/usr/bin/env bash
ssh -N -L 16379:my-redis.abc123.0001.use1.cache.amazonaws.com:6379 bastion-prod

redis-cli -h localhost -p 16379
