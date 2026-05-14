#!/usr/bin/env bash
# Force a specific key:
ssh -i ~/.ssh/id_ed25519_specific -v user@host

# If agent has too many keys (max auth tries exceeded):
ssh -o IdentitiesOnly=yes -i ~/.ssh/the_right_key user@host
