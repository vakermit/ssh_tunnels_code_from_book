#!/usr/bin/env bash
# Socket forwarding (if Docker uses Unix socket, not TCP):
ssh -N -L /tmp/docker-remote.sock:/var/run/docker.sock user@docker-host

DOCKER_HOST=unix:///tmp/docker-remote.sock docker ps
