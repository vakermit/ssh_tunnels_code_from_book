#!/usr/bin/env bash
# Install the AAD SSH Login extension on the VM
az vm extension set \
    --publisher Microsoft.Azure.ActiveDirectory \
    --name AADSSHLoginForLinux \
    --resource-group myRG \
    --vm-name myVM

# SSH using Entra ID:
az ssh vm --resource-group myRG --name myVM
# Authenticates via your Entra ID token — no SSH key needed

# You'll need the appropriate RBAC role assigned:
# "Virtual Machine Administrator Login" or "Virtual Machine User Login"
