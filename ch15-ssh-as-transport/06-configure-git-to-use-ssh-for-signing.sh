#!/usr/bin/env bash
# Configure Git to use SSH for signing
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true  # Sign all commits

# Create an allowed signers file (for verification)
echo "$(git config user.email) $(cat ~/.ssh/id_ed25519.pub)" >> ~/.ssh/allowed_signers
git config --global gpg.ssh.allowedSignersFile ~/.ssh/allowed_signers

# Now commits are signed automatically
git commit -m "This commit is SSH-signed"

# Verify a signature
git log --show-signature -1
