#!/usr/bin/env bash
# Access an Istio-managed service from outside the mesh:
# The sidecar proxy handles mTLS between services,
# but your SSH tunnel connects to the pod's localhost (bypassing the sidecar)

ssh -L 8080:pod-ip:8080 bastion -N
# This hits the application directly, bypassing Istio

# To go through the mesh properly:
ssh -L 8080:service-name.namespace.svc.cluster.local:80 bastion -N
# This resolves through Kubernetes DNS and routes through the mesh
