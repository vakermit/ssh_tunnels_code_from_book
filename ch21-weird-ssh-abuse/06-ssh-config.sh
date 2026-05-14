#!/usr/bin/env bash
# ~/.ssh/config
Host escaped
    HostName localhost
    Port 2222
    ProxyCommand wstunnel client -L stdio://127.0.0.1:22 wss://tunnel.example.com:443
    User myuser
    IdentityFile ~/.ssh/escape-key
