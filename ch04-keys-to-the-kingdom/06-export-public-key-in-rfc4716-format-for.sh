#!/usr/bin/env bash
# Export public key in RFC4716 format (for import into commercial SSH servers):
ssh-keygen -e -f ~/.ssh/id_ed25519.pub

# Import a key from RFC4716 format:
ssh-keygen -i -f imported_key.pub
