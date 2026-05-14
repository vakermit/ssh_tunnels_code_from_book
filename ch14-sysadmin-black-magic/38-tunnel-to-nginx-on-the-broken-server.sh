#!/usr/bin/env bash
# Tunnel to nginx on the broken server
ssh -L 8080:localhost:80 broken-server

# In another terminal:
curl http://localhost:8080
# You can reach the web server even though the firewall blocks port 80!
