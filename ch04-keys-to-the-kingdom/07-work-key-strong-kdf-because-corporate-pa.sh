#!/usr/bin/env bash
# Work key (strong KDF because corporate paranoia):
ssh-keygen -t ed25519 -a 200 -f ~/.ssh/id_ed25519_work -C "alice@megacorp - 2026"

# Personal key:
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_personal -C "alice@home - 2026"

# Automation key (no passphrase — see note below):
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519_automation -N "" -C "automation@deploy-server"
