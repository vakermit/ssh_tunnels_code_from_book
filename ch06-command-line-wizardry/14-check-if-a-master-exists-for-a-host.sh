#!/usr/bin/env bash
# Check if a master exists for a host
ssh -O check user@server

# Stop the master (closes all multiplexed sessions)
ssh -O exit user@server

# Ask the master to stop accepting new sessions
ssh -O stop user@server

# Add forwarding through existing master
ssh -O forward -L 5432:db:5432 user@server
ssh -O forward -R 8080:localhost:3000 user@server
# Remove a forward through existing master
ssh -O cancel -L 5432:db:5432 user@server
