#!/usr/bin/env bash
# Classic pattern: tunnel to a database
ssh -L 5432:localhost:5432 -N db-server
# Then: psql -h localhost -p 5432 -U myuser mydb
