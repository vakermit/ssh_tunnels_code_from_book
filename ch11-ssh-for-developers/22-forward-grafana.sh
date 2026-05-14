#!/usr/bin/env bash
# Forward Grafana
ssh -L 3000:$(kubectl get svc grafana -n monitoring -o jsonpath='{.spec.clusterIP}'):3000 k8s-node -N

# Or if you can reach the node, use kubectl port-forward through the tunnel
ssh -L 6443:k8s-api.internal:6443 bastion -N &
kubectl port-forward -n monitoring svc/grafana 3000:3000

# Forward ArgoCD
kubectl port-forward -n argocd svc/argocd-server 8080:443
