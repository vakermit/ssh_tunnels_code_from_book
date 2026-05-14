#!/usr/bin/env bash
ssh-keygen \
  -t ed25519 \                    # Algorithm type
  -C "alice@laptop - production" \ # Comment (helps identify keys later)
  -f ~/.ssh/id_ed25519_prod \      # Output filename (custom, not default)
  -a 100                           # KDF rounds for passphrase (higher = slower brute force)
