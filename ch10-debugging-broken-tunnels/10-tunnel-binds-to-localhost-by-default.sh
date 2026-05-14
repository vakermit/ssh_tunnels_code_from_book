#!/usr/bin/env bash
# Tunnel binds to localhost by default:
ssh -L 5432:db:5432 bastion

# This works:
psql -h 127.0.0.1 -p 5432

# This DOESN'T (connects to the real remote db directly, bypassing tunnel):
psql -h db.internal.corp -p 5432
