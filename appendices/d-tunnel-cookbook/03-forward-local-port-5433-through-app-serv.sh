#!/usr/bin/env bash
# Forward local port 5433 → through app server → to internal database
ssh -L 5433:db.internal.corp:5432 user@appserver.corp.com -N
