#!/usr/bin/env bash
# MySQL replication through an SSH tunnel (when networks don't peer):
ssh -L 3307:primary-db.dc1.internal:3306 bastion-dc1 -N &
# Configure replica to connect to localhost:3307 as its source

# PostgreSQL streaming replication:
ssh -L 5433:pg-primary.internal:5432 bastion -N &
# Configure standby's primary_conninfo to use localhost:5433
