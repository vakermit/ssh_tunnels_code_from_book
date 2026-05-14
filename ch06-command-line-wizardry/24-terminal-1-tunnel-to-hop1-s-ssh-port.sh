#!/usr/bin/env bash
# Terminal 1: Tunnel to hop1's SSH port
ssh -L 2222:hop2.internal:22 user1@hop1

# Terminal 2: SSH through the tunnel
ssh -p 2222 -i /path/to/key user2@localhost
