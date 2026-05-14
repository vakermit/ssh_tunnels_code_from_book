#!/usr/bin/env bash
# Switch to remote docker
docker context use docker-dev

# Run your stack remotely, access it locally
docker compose up -d
# Visit localhost:3000 — it's forwarded from the remote host
