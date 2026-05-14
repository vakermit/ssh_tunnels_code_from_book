#!/usr/bin/env bash
# AKS provides `az aks command invoke` for running commands without SSH:
az aks command invoke --resource-group myRG --name myCluster \
    --command "kubectl get pods -A"

# For actual tunneling, use Azure Bastion to a node:
az network bastion tunnel --name myBastion --resource-group myRG \
    --target-resource-id <node-resource-id> --resource-port 22 --port 2222
ssh -p 2222 -L 8080:cluster-service:80 azureuser@localhost
