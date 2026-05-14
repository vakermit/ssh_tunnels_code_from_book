#!/usr/bin/env bash
# Create user CA
ssh-keygen -t ed25519 -f /etc/ssh/ca_user_key -C "company-user-ca"

# Sign a user's key
ssh-keygen -s /etc/ssh/ca_user_key \
    -I "alice@company.com" \
    -n alice,deploy \
    -V +24h \
    ~/.ssh/id_ed25519.pub

# On servers, trust the user CA:
# /etc/ssh/sshd_config
TrustedUserCAKeys /etc/ssh/ca_user_key.pub

# Alice can now SSH to any server without putting her key in authorized_keys
# Certificate expires in 24 hours — automatic rotation!
