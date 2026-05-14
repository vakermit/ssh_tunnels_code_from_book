#!/usr/bin/env bash
# Tunnel to K8s API server (through bastion that can reach the cluster):
ssh -N -L 6443:k8s-api.internal.company.com:6443 user@bastion

# Edit kubeconfig to use the tunnel:
# server: https://127.0.0.1:6443
# (you may need to add the CA cert or use --insecure-skip-tls-verify for testing)
