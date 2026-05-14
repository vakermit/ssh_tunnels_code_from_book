#!/usr/bin/env bash
# Start the agent (usually done by your desktop environment):
eval $(ssh-agent -s)

# Add your key to the agent:
ssh-add ~/.ssh/id_ed25519
# Enter passphrase for /home/alice/.ssh/id_ed25519: ********
# Identity added: /home/alice/.ssh/id_ed25519 (alice@workstation)

# List keys in the agent:
ssh-add -l
# 256 SHA256:xXxXx... alice@workstation (ED25519)

# Remove all keys from the agent:
ssh-add -D
