#!/usr/bin/env bash
chmod 600 ~/.ssh/id_ed25519
chmod 600 ~/.ssh/id_rsa
chmod 700 ~/.ssh/
# Ensure ownership:
chown -R $USER:$(id -gn) ~/.ssh/
