#!/usr/bin/env bash
# Forward to a pod directly:
kubectl port-forward pod/my-pod 8080:80

# Forward to a service (load-balanced across pods):
kubectl port-forward svc/my-service 8080:80

# Forward to a deployment (picks one pod):
kubectl port-forward deployment/my-app 8080:80
