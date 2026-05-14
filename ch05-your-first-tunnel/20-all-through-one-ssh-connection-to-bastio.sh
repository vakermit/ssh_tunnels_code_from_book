#!/usr/bin/env bash
ssh -f -N \
    -L 15432:db.internal:5432 \
    -L 18080:api-staging.internal:8080 \
    -D 1080 \
    -o ServerAliveInterval=60 \
    deploy@bastion.company.com
