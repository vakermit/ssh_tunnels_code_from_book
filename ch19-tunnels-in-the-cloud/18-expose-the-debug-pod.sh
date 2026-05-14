#!/usr/bin/env bash
# Expose the debug pod:
kubectl port-forward pod/debug-tunnel 2222:2222 &

# Now SSH through it for full tunnel capabilities:
ssh -p 2222 -D 1080 tunnel@localhost
# SOCKS proxy now routes through the cluster network
