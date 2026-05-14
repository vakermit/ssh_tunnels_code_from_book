#!/usr/bin/env bash
# Get the fingerprint multiple ways:
ssh-keygen -l -f ~/.ssh/id_ed25519.pub                    # SHA256 (default)
ssh-keygen -l -E md5 -f ~/.ssh/id_ed25519.pub             # MD5 (legacy)
ssh-keygen -l -E sha256 -f ~/.ssh/id_ed25519.pub          # Explicit SHA256
ssh-keygen -lv -f ~/.ssh/id_ed25519.pub                   # With randomart

# Compare: the fingerprint of the public key and private key are the same
ssh-keygen -l -f ~/.ssh/id_ed25519
ssh-keygen -l -f ~/.ssh/id_ed25519.pub
