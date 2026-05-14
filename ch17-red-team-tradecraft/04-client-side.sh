#!/usr/bin/env bash
# Client side
iodine -f -P secretpassword t.example.com

# This creates a tun0 interface with an IP in the 10.0.0.0/24 range
# Now SSH through the DNS tunnel:
ssh user@10.0.0.1
