#!/usr/bin/env bash
# On VPS:
ss -tlnp | grep 2222
# Expected: LISTEN on port 2222

# From anywhere:
ssh -p 2222 homeuser@vps.example.com
# Connects to your home server through the reverse tunnel
