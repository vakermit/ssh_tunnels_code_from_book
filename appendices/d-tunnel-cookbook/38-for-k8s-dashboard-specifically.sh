#!/usr/bin/env bash
# For K8s Dashboard specifically:
ssh -N -L 8001:localhost:8001 user@bastion
# On bastion, run: kubectl proxy --address=0.0.0.0 --port=8001
# Then locally:
# http://localhost:8001/api/v1/namespaces/
#   kubernetes-dashboard/services/
#   https:kubernetes-dashboard:/proxy/

# Simpler: port-forward through tunnel
ssh -t -J user@bastion user@k8s-node \
    'kubectl port-forward -n monitoring \
    svc/grafana 3000:3000 --address=0.0.0.0'
# Access Grafana at localhost:3000 (need another local forward for this)
