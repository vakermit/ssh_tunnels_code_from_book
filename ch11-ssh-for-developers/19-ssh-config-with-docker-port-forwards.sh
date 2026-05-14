#!/usr/bin/env bash
# SSH config with Docker port forwards
Host docker-dev
    HostName dev-server.internal
    User dev
    # Forward Docker socket
    # (Alternative: use DOCKER_HOST=ssh://docker-dev)
    LocalForward 3000 localhost:3000
    LocalForward 8080 localhost:8080
