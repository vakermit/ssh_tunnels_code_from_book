#!/usr/bin/env bash
ssh -v -o ProxyCommand='ncat --proxy proxy.corp.com:8080 \
    --proxy-type http %h %p' \
    user@external.example.com 2>&1 | grep "Authenticated"
