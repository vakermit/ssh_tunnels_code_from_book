#!/usr/bin/env bash
# Situation: Kubernetes API server is unreachable from your network
# (bad network policy, broken ingress, whatever)
# But you can SSH to a node in the cluster:
ssh -L 6443:kubernetes.default.svc:443 node01

# Now: kubectl --server=https://localhost:6443 get pods
# You've bypassed the entire network layer
