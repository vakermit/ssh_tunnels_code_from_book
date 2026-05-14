#!/usr/bin/env bash
# SSH to a node and forward to a ClusterIP service:
ssh -L 8080:10.100.200.50:80 node-01.k8s.internal

# Or create a SOCKS proxy for full cluster network access:
ssh -D 1080 node-01.k8s.internal
