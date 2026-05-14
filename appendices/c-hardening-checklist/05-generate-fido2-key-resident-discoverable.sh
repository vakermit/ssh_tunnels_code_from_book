#!/usr/bin/env bash
# Generate FIDO2 key (resident, discoverable)
ssh-keygen -t ed25519-sk -O resident -O verify-required

# Generate FIDO2 key (non-resident, touch only)
ssh-keygen -t ed25519-sk

# sshd_config — no special config needed
# Just add the -sk public key to authorized_keys
# Hardware touch is enforced by the key itself

# For verify-required keys (PIN + touch):
PubkeyAcceptedAlgorithms sk-ssh-ed25519-cert-v01@openssh.com,sk-ssh-ed25519@openssh.com,ssh-ed25519
