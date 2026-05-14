#!/usr/bin/env bash
# Production database tunnel
TUNNEL_HOST="bastion.prod.example.com"
TUNNEL_USER="deploy"
TUNNEL_LOCAL_PORT=15432
TUNNEL_REMOTE_HOST="db-primary.internal"
TUNNEL_REMOTE_PORT=5432
TUNNEL_TYPE="local"
TUNNEL_IDENTITY="${HOME}/.ssh/prod_ed25519"
TUNNEL_SSH_OPTS="-o Compression=yes"
