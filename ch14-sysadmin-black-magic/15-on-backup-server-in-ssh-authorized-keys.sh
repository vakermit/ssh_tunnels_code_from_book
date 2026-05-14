#!/usr/bin/env bash
# On backup server, in ~/.ssh/authorized_keys:
command="borg serve --restrict-to-path /backups/myhost --append-only",restrict ssh-ed25519 AAAA... backup-key

# --append-only means even if the source server is compromised,
# the attacker can't delete old backups. They can only add new ones.
