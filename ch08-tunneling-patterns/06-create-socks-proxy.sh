#!/usr/bin/env bash
# Create SOCKS proxy
ssh -D 1080 bastion.corp.com

# Route only specific apps through it
# (browser via proxy settings, curl, etc.)
curl --socks5-hostname localhost:1080 http://internal-dashboard.corp:8080

# Everything else — direct
curl https://google.com  # Goes out your normal internet
