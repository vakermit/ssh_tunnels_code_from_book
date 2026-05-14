#!/usr/bin/env bash
# Login (gets a short-lived certificate):
tsh login --proxy=teleport.company.com

# List available nodes:
tsh ls

# SSH (uses certificate, not keys):
tsh ssh user@node-name

# Tunnel (same syntax as SSH):
tsh ssh -L 5432:db.internal:5432 user@node-name -N

# Access is logged, recorded, and expires in hours (configurable)
