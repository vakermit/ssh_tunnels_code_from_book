#!/usr/bin/env bash
# 1. Generate a primary key (with strong passphrase):
ssh-keygen -t ed25519 -a 100 -C "$(whoami)@$(hostname) $(date +%Y-%m)" -f ~/.ssh/id_ed25519

# 2. Generate a FIDO2 key for high-security hosts (if you have a YubiKey):
ssh-keygen -t ed25519-sk -O resident -O verify-required -f ~/.ssh/id_ed25519_sk

# 3. Configure the agent with a timeout:
ssh-add -t 28800 ~/.ssh/id_ed25519    # 8-hour timeout

# 4. Configure SSH to use specific keys for specific hosts:
cat >> ~/.ssh/config << 'EOF'
Host work-*
    IdentityFile ~/.ssh/id_ed25519
    IdentitiesOnly yes

Host personal-*
    IdentityFile ~/.ssh/id_ed25519_personal
    IdentitiesOnly yes

Host critical-*
    IdentityFile ~/.ssh/id_ed25519_sk
    IdentitiesOnly yes
EOF

# 5. Set proper permissions:
chmod 700 ~/.ssh
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/config
