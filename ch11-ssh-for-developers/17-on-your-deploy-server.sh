#!/usr/bin/env bash
# On your deploy server
ssh-keygen -t ed25519 -f ~/.ssh/deploy_key -N "" -C "deploy@production"

# Add the .pub content as a deploy key in GitHub/GitLab repo settings
# Then in ~/.ssh/config:
Host github-deploy
    HostName github.com
    User git
    IdentityFile ~/.ssh/deploy_key
