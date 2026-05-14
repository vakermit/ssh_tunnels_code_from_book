#!/usr/bin/env bash
-o ServerAliveInterval=60       # Keepalive every 60 seconds
-o ServerAliveCountMax=3        # Die after 3 missed keepalives
-o ConnectTimeout=10            # Give up after 10 seconds
-o StrictHostKeyChecking=accept-new  # Accept new keys, reject changed ones
-o IdentitiesOnly=yes           # Only use specified key, not agent keys
-o ProxyCommand="..."           # Custom proxy command
