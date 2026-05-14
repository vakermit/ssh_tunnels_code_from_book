#!/usr/bin/env bash
# Azure Bastion native tunnel:
az network bastion tunnel \
    --name my-bastion \
    --resource-group my-rg \
    --target-resource-id /subscriptions/.../virtualMachines/my-vm \
    --resource-port 22 \
    --port 2222

# Now SSH to localhost:2222 to reach the VM through Azure Bastion
ssh -p 2222 azureuser@localhost

# Chain it for deeper access:
ssh -p 2222 -L 5432:private-db.postgres.database.azure.com:5432 azureuser@localhost
