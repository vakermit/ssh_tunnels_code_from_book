#!/usr/bin/env bash
# Add to your SSH config
mkdir -p ~/.ssh/sockets

# Add ControlMaster config (see fleet management section above)
# Then test the speed difference:
time ssh broken-server "echo first"  # Slow (new connection)
time ssh broken-server "echo second"  # Fast (reuses connection)
