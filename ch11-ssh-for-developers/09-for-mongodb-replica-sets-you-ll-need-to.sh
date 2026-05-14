#!/usr/bin/env bash
ssh -L 27017:mongo-primary.internal:27017 \
    -L 27018:mongo-secondary1.internal:27017 \
    -L 27019:mongo-secondary2.internal:27017 \
    bastion-host -N
