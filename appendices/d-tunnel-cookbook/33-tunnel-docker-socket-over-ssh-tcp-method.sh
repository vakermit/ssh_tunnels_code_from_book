#!/usr/bin/env bash
# Tunnel Docker socket over SSH (TCP method):
ssh -N -L 2375:localhost:2375 user@docker-host

# Then use Docker CLI:
DOCKER_HOST=tcp://127.0.0.1:2375 docker ps
DOCKER_HOST=tcp://127.0.0.1:2375 docker-compose up -d
