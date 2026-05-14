#!/usr/bin/env bash
ssh -N \
  -L 5432:db-prod:5432 \
  -L 8080:dashboard.internal:80 \
  -L 6379:cache.internal:6379 \
  bastion.corp.com
