#!/usr/bin/env bash
# Check SOCKS proxy is listening
ss -tlnp | grep 1080

# Test DNS resolution through proxy
curl --socks5-hostname 127.0.0.1:1080 http://internal-dns-only-host.corp/health
