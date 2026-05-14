#!/usr/bin/env bash
# Start the tunnel
ssh -D 1080 -N -f -p 443 user@your-server-ip

# Test without proxy
curl ifconfig.me
# Note: this should show YOUR current IP

# Test with proxy
curl --socks5-hostname localhost:1080 ifconfig.me
# Note: this should show your SERVER's IP

# If they're different, your tunnel works!
