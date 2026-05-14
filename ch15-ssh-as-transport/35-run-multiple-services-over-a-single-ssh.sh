#!/usr/bin/env bash
# Run multiple services over a single SSH connection
# (reduces handshake overhead, shares the control channel)
ssh -L 5432:db:5432 \
    -L 6379:redis:6379 \
    -L 9200:elastic:9200 \
    -L 8080:api:8080 \
    -L 3000:grafana:3000 \
    -N -f \
    -o ControlMaster=auto \
    -o ControlPath=/tmp/dev-tunnel \
    -o ControlPersist=yes \
    bastion

# All five services, one SSH connection, one authentication
# Add more forwards dynamically without reconnecting:
ssh -S /tmp/dev-tunnel -O forward -L 8500:consul:8500 bastion
