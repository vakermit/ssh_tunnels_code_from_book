#!/usr/bin/env bash
# Install fwknop
apt install fwknop-server fwknop-client

# SPA sends a single encrypted+authenticated packet
# Even if intercepted, it can't be replayed (includes timestamp)
fwknop -A tcp/22 -D server-ip

# Then immediately:
ssh user@server-ip
