#!/usr/bin/env bash
# This will still work in 2040:
ssh -L 5432:db:5432 bastion
psql -h localhost -p 5432
