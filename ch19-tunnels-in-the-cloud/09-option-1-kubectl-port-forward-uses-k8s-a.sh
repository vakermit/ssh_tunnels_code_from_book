#!/usr/bin/env bash
# Option 1: kubectl port-forward (uses K8s API, not SSH)
kubectl port-forward svc/my-internal-service 8080:80

# Option 2: SSH tunnel to a node, then reach the service IP
ssh -N -L 8080:10.100.50.123:80 bastion-prod

# Option 3: SOCKS proxy through a node for full cluster network access
ssh -D 1080 -N bastion-prod
# Then configure your tools to use SOCKS5 proxy at localhost:1080
# You can now reach any ClusterIP directly
