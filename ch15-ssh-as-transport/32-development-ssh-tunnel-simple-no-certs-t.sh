#!/usr/bin/env bash
# Development: SSH tunnel (simple, no certs to manage)
ssh -L 5432:db.internal:5432 -N bastion-dev
psql -h localhost

# Staging: SSH tunnel via bastion (mimics prod network topology)
ssh -L 5432:staging-db:5432 -N bastion-staging

# Production: Native TLS (no SSH dependency, connection pooling works)
# Application config:
DATABASE_URL="postgresql://app@db.prod:5432/mydb?sslmode=verify-full&sslcert=..."
