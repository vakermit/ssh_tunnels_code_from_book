#!/usr/bin/env bash
# Add a key with a lifetime (auto-removed after 8 hours):
ssh-add -t 28800 ~/.ssh/id_ed25519

# Add a key requiring confirmation for each use:
ssh-add -c ~/.ssh/id_ed25519
# Every SSH operation will pop up a dialog asking "Allow use of key?"
