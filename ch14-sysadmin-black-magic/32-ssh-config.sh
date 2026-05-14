#!/usr/bin/env bash
# ~/.ssh/config
Host *.prod.internal
    ControlMaster auto
    ControlPath ~/.ssh/sockets/%r@%h-%p
    ControlPersist 600

# First connection: full handshake (slow)
# Subsequent connections: reuse socket (instant)

# Create the socket directory
mkdir -p ~/.ssh/sockets
chmod 700 ~/.ssh/sockets
