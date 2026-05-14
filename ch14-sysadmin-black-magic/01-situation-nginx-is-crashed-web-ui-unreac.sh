#!/usr/bin/env bash
# Situation: nginx is crashed, web UI unreachable
# But SSH works — tunnel to the web UI's local port
ssh -L 8443:localhost:443 admin@broken-server

# Now browse to https://localhost:8443 — you have the web UI
# even though it's not reachable from the network
