#!/usr/bin/env bash
# After OIDC authentication:
ssh -L 5432:db.internal:5432 bastion.corp.com
# No password prompt. No key passphrase. Just... connects.
# The cert was issued 30 seconds ago and expires in 4 hours.
