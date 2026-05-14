#!/usr/bin/env bash
# ~/.ssh/config for a fully corporate-proxy-aware setup
Host *
    # Try direct first, fall back to proxy
    ProxyCommand bash -c 'nc -w 3 %h %p 2>/dev/null || corkscrew proxy.corp:8080 %h %p'
