#!/usr/bin/env bash
# Remote: start delve headless
dlv debug --headless --listen=:2345 --api-version=2

# Local: tunnel
ssh -L 2345:localhost:2345 remote-server -N
