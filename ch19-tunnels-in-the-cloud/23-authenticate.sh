#!/usr/bin/env bash
# Authenticate:
boundary authenticate

# Connect (creates a tunnel automatically):
boundary connect ssh -target-id ttcp_abc123
# This opens a local port that tunnels to the target through Boundary

# For database access:
boundary connect postgres -target-id ttcp_def456 -dbname production
