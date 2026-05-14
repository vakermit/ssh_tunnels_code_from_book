#!/usr/bin/env bash
# Generate a FIDO2 key (resident — stored on the YubiKey):
ssh-keygen -t ed25519-sk -O resident -O verify-required -C "alice@yubikey5"

# Generate a FIDO2 key (non-resident — handle stored on disk, key on device):
ssh-keygen -t ed25519-sk -C "alice@yubikey5"
