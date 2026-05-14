#!/usr/bin/env bash
# One-shot: run a command on remote Docker
DOCKER_HOST=ssh://user@remote-server docker ps

# Create a persistent context
docker context create remote-server --docker "host=ssh://user@remote-server"
docker context use remote-server

# Now ALL docker commands target the remote host
docker ps
docker compose up -d
docker logs my-container
