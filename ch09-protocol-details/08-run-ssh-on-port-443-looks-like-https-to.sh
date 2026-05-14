#!/usr/bin/env bash
# Run SSH on port 443 (looks like HTTPS to dumb firewalls):
# Server sshd_config:
Port 443

# Client:
ssh -p 443 server.example.com
