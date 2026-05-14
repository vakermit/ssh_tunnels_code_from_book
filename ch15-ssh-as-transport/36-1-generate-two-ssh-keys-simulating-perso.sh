#!/usr/bin/env bash
# 1. Generate two SSH keys (simulating personal and work)
ssh-keygen -t ed25519 -f ~/.ssh/lab_account1 -C "account1"
ssh-keygen -t ed25519 -f ~/.ssh/lab_account2 -C "account2"

# 2. Create SSH config entries
cat >> ~/.ssh/config << 'EOF'
Host github.com-account1
    Hostname github.com
    User git
    IdentityFile ~/.ssh/lab_account1
    IdentitiesOnly yes

Host github.com-account2
    Hostname github.com
    User git
    IdentityFile ~/.ssh/lab_account2
    IdentitiesOnly yes
EOF

# 3. Test which key is presented
ssh -T github.com-account1
ssh -T github.com-account2
# Each should identify as a different GitHub user

# 4. Configure commit signing
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/lab_account1.pub
