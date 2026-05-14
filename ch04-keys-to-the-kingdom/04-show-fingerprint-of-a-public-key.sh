#!/usr/bin/env bash
# Show fingerprint of a public key:
ssh-keygen -l -f ~/.ssh/id_ed25519.pub
# Output: 256 SHA256:xXxXxXxXxXxXxXxXxXxXxXxXxXxXxXxXxXx alice@workstation (ED25519)

# Show fingerprint in the old MD5 hex format (for comparing with older systems):
ssh-keygen -l -E md5 -f ~/.ssh/id_ed25519.pub

# Show the randomart visual (useless in practice, fun at parties):
ssh-keygen -lv -f ~/.ssh/id_ed25519.pub
