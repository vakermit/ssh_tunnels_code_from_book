#!/usr/bin/env bash
# px acts as a local proxy that authenticates to the corporate proxy
px --listen 127.0.0.1 --port 3128 --server proxy.corp.com --port 8080

# Then point corkscrew at localhost:3128 (px handles the NTLM dance)
ProxyCommand corkscrew 127.0.0.1 3128 %h %p
