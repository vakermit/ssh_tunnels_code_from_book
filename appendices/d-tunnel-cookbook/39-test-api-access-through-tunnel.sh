#!/usr/bin/env bash
# Test API access through tunnel:
kubectl --server=https://127.0.0.1:6443 cluster-info
kubectl get nodes
