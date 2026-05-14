#!/usr/bin/env bash
ssh -L 5432:db-prod.internal.corp:5432 \
    -L 3000:localhost:3000 \
    -L 8080:jenkins.internal.corp:8080 \
    deploy@bastion.yourcompany.com
