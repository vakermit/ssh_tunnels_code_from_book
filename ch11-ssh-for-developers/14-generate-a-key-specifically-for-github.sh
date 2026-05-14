#!/usr/bin/env bash
# Generate a key specifically for GitHub
ssh-keygen -t ed25519 -C "yourname@company.com" -f ~/.ssh/id_ed25519_github

# Add to your SSH agent
ssh-add ~/.ssh/id_ed25519_github

# Test it
ssh -T git@github.com
