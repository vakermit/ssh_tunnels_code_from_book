#!/usr/bin/env bash
# Generate a FIDO2-backed SSH key
ssh-keygen -t ed25519-sk -C "jdoe-yubikey-2026"
# Tap your YubiKey when prompted

# This creates:
# ~/.ssh/id_ed25519_sk      — a "handle" (not the actual private key!)
# ~/.ssh/id_ed25519_sk.pub  — the public key

# The private key exists ONLY inside the YubiKey
# Even if someone copies id_ed25519_sk, they can't use it without the physical device

# Use it like any other key:
ssh -i ~/.ssh/id_ed25519_sk user@host
# You'll need to tap the YubiKey for each connection
