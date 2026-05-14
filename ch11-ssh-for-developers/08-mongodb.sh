#!/usr/bin/env bash
ssh -L 27017:mongo-host.internal:27017 bastion-host -N
# mongosh "mongodb://localhost:27017/mydb"
