#!/usr/bin/env bash
# The meta-verify: send data through and confirm it arrives
# Terminal 1 (on target behind tunnel): nc -l -p 80
# Terminal 2 (local): echo "TUNNEL TEST $(date)" | nc 127.0.0.1 8080
# Terminal 1 should show the message
