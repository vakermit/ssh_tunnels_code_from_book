#!/usr/bin/env bash
# Generate an ED25519 key (recommended):
ssh-keygen -t ed25519 -C "alice@workstation - 2026"

# Interactive prompts:
# Enter file: ~/.ssh/id_ed25519 (default, or choose custom path)
# Enter passphrase: (ALWAYS use a passphrase — see below)
