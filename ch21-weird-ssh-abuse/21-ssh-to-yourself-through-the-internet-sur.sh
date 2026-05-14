#!/usr/bin/env bash
# SSH to yourself through the internet (surprisingly useful for NAT testing):
ssh -R 2222:localhost:22 user@vps
ssh -p 2222 user@vps  # This connects back to you via the VPS
