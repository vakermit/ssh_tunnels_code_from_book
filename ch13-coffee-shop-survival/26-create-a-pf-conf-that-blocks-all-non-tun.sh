#!/usr/bin/env bash
# Create a pf.conf that blocks ALL non-tunneled traffic
cat > ~/pf-tunnel-only.conf << 'EOF'
# Block everything except SSH to our server and loopback
block all
pass on lo0 all
pass out proto tcp from any to your-server-ip port 443
pass out proto udp from any to any port 67  # DHCP
pass out proto udp from any to any port 68  # DHCP
EOF

# Enable (requires sudo)
sudo pfctl -f ~/pf-tunnel-only.conf -e

# Now if the tunnel drops, NOTHING gets through
# No accidental cleartext leaks

# Disable when done
sudo pfctl -d
