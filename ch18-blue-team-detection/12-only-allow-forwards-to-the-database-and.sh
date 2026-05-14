#!/usr/bin/env bash
# Only allow forwards to the database and web servers
Match User webapp-deploy
    AllowTcpForwarding local
    PermitOpen webapp-db.internal:5432 webapp-cache.internal:6379
    PermitOpen webapp-search.internal:9200
