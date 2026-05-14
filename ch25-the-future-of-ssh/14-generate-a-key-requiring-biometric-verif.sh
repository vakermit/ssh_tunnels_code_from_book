#!/usr/bin/env bash
# Generate a key requiring biometric verification
ssh-keygen -t ed25519-sk -O verify-required -C "jdoe-bio"

# Now SSH requires:
# 1. Physical presence of the hardware key
# 2. Fingerprint match on the device
# Even tapping isn't enough — it must be YOUR finger

# For tunnel automation, this creates an interesting challenge:
# You can't automate YubiKey taps. So persistent tunnels need a different approach:
# - Use hardware keys for initial bastion authentication
# - Use short-lived certificates (issued after hardware auth) for tunnel maintenance
# - The tunnel manager re-authenticates when certs expire
