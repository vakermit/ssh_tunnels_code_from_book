#!/usr/bin/env bash
# Tunnel binds to IPv4 localhost (127.0.0.1):
ssh -L 5432:db:5432 bastion

# Application connects to IPv6 localhost (::1) — misses the tunnel!
# Fix: bind to both
ssh -L [::1]:5432:db:5432 -L 127.0.0.1:5432:db:5432 bastion

# Or bind to all interfaces:
ssh -L \*:5432:db:5432 bastion  # Careful — exposes to your network!
