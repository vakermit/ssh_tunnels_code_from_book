#!/usr/bin/env bash
# Configure browser (Firefox recommended — has its own proxy settings)
# Settings → Network → Manual proxy → SOCKS Host: 127.0.0.1 Port: 1080 → SOCKS v5
# Check "Proxy DNS when using SOCKS v5"

# Or use with curl:
curl --socks5-hostname 127.0.0.1:1080 http://internal-app.corp:8080

# Or use with proxychains:
# /etc/proxychains4.conf → socks5 127.0.0.1 1080
proxychains4 nmap -sT -Pn 10.0.0.0/24 -p 80,443,8080
