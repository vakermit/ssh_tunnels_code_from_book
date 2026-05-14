#!/usr/bin/env bash
Host k8s-tools
    HostName bastion.company.com
    User ops
    LocalForward 6443 k8s-api.internal:6443
    LocalForward 3000 grafana-node.internal:3000
    LocalForward 9090 prometheus-node.internal:9090
    LocalForward 8080 argocd-node.internal:8080
