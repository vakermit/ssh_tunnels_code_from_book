#!/usr/bin/env bash
# On the remote server, start Node with inspect
node --inspect=0.0.0.0:9229 app.js

# On your machine, tunnel it
ssh -L 9229:localhost:9229 remote-server -N

# Now in VS Code, attach with this launch config:
