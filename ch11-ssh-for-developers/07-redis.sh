#!/usr/bin/env bash
ssh -L 6379:redis-host.internal:6379 bastion-host -N
# redis-cli -h 127.0.0.1 -p 6379
