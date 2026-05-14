#!/usr/bin/env bash
# Generate a CA key pair (do this ONCE, guard the private key with your life)
ssh-keygen -t ed25519 -f /etc/ssh/ca_user_key -C "SSH User CA"

# Sign a user's public key to create a certificate
ssh-keygen -s /etc/ssh/ca_user_key \
    -I "jdoe-laptop-2026" \
    -n "jdoe,admin" \
    -V +8h \
    -z 1001 \
    /home/jdoe/.ssh/id_ed25519.pub

# This creates: /home/jdoe/.ssh/id_ed25519-cert.pub
# -I: Certificate identity (for logging)
# -n: Principals (usernames this cert can authenticate as)
# -V: Validity period (+8h = expires in 8 hours!)
# -z: Serial number (for revocation tracking)

# On the server, trust the CA:
# /etc/ssh/sshd_config
TrustedUserCAKeys /etc/ssh/ca_user_key.pub
# That's it. No authorized_keys needed.

# View a certificate's details:
ssh-keygen -L -f /home/jdoe/.ssh/id_ed25519-cert.pub
