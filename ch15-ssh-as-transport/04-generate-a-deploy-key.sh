#!/usr/bin/env bash
# Generate a deploy key
ssh-keygen -t ed25519 -f ~/.ssh/deploy_myapp -C "deploy-key-myapp"

# Add the public key to the repository's Settings → Deploy Keys
# Check "Allow write access" only if the server needs to push

# SSH config for the deploy key
Host github.com-deploy-myapp
    Hostname github.com
    User git
    IdentityFile ~/.ssh/deploy_myapp
    IdentitiesOnly yes
