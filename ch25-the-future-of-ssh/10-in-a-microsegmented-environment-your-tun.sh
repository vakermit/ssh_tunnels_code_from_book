#!/usr/bin/env bash
# In a microsegmented environment, your tunnel must be authorized:
# The network fabric (NSX, Cilium, Calico) must allow:
# 1. Your workstation → Bastion:22
# 2. Bastion → Target:target_port
# Without these explicit rules, your SSH tunnel packets are dropped
# regardless of how cleverly you set up the tunnel

# This means tunnels become declarative infrastructure:
# network-policy.yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-ssh-tunnel-to-db
spec:
  podSelector:
    matchLabels:
      role: bastion
  egress:
    - to:
        - podSelector:
            matchLabels:
              role: database
      ports:
        - port: 5432
          protocol: TCP
