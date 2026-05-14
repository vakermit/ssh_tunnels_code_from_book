#!/usr/bin/env bash
# Generate a resident key (stored entirely on YubiKey)
ssh-keygen -t ed25519-sk -O resident -O application=ssh:production -C "jdoe-resident"
# Tap YubiKey

# On a NEW machine (you don't have any key files):
ssh-keygen -K
# This downloads resident credentials from the YubiKey
# Creates id_ed25519_sk_rk and id_ed25519_sk_rk.pub in current directory

# Now you can SSH from any machine just by plugging in your YubiKey
ssh -i ./id_ed25519_sk_rk user@host
# Tap to authenticate

# Multiple resident keys can be stored on one YubiKey
# Use -O application= to namespace them:
ssh-keygen -t ed25519-sk -O resident -O application=ssh:work
ssh-keygen -t ed25519-sk -O resident -O application=ssh:personal
ssh-keygen -t ed25519-sk -O resident -O application=ssh:emergency
