#!/usr/bin/env bash
# Method 1: Using netcat (nc/ncat) with HTTP CONNECT
ssh -o ProxyCommand='ncat --proxy proxy.corp.com:8080 \
    --proxy-type http %h %p' user@external.example.com

# Method 2: Using corkscrew (purpose-built for this)
ssh -o ProxyCommand='corkscrew proxy.corp.com 8080 %h %p \
    ~/.ssh/proxy_auth' user@external.example.com

# Method 3: Using openssl s_client (if proxy terminates TLS)
ssh -o ProxyCommand='openssl s_client \
    -connect proxy.corp.com:8443 -quiet 2>/dev/null' \
    user@external.example.com
