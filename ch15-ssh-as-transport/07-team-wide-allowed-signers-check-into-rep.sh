#!/usr/bin/env bash
# Team-wide allowed_signers (check into repo)
# .ssh-allowed-signers in the repo root:
alice@company.com ssh-ed25519 AAAA...alice-key
bob@company.com ssh-ed25519 AAAA...bob-key
charlie@company.com ssh-ed25519 AAAA...charlie-key

# Per-repo config pointing to the shared file
git config gpg.ssh.allowedSignersFile .ssh-allowed-signers
