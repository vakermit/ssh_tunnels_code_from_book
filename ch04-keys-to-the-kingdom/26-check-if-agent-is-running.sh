#!/usr/bin/env bash
# Check if agent is running:
echo $SSH_AUTH_SOCK
ssh-add -l

# If no agent, start one:
eval $(ssh-agent -s)

# Add your key:
ssh-add ~/.ssh/id_ed25519

# List loaded keys:
ssh-add -l

# Add with timeout (removed after 60 seconds — for testing):
ssh-add -t 60 ~/.ssh/id_ed25519
# Wait 60 seconds, then:
ssh-add -l    # Key should be gone

# Remove all keys:
ssh-add -D
