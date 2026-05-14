#!/usr/bin/env bash
# When you need to access many internal services (not just specific ports)
ssh -D 1080 -N bastion-staging

# Configure your HTTP client to use the SOCKS proxy
# Python requests:
import requests
proxies = {"http": "socks5://localhost:1080", "https": "socks5://localhost:1080"}
response = requests.get("http://api.internal.staging/health", proxies=proxies)

# curl:
curl --socks5 localhost:1080 http://api.internal.staging/health
