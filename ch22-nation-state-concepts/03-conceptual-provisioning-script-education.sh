#!/usr/bin/env bash
# Conceptual provisioning script (educational):
#!/bin/bash
# Generate fresh, unique identity for this operation
OPERATION_ID=$(openssl rand -hex 8)
SSH_KEY="/tmp/op_${OPERATION_ID}"

# Generate ephemeral key (never reused)
ssh-keygen -t ed25519 -f "$SSH_KEY" -N "" -C "$OPERATION_ID"

# Deploy infrastructure (provider selected from rotation)
PROVIDER=$(shuf -n1 -e aws gcp do vultr hetzner)
REGION=$(get_random_region $PROVIDER)

echo "Deploying to $PROVIDER / $REGION for operation $OPERATION_ID"
# ... deployment logic ...

# After operation completes:
cleanup() {
    destroy_infrastructure $OPERATION_ID
    shred -u "$SSH_KEY" "${SSH_KEY}.pub"
    unset OPERATION_ID
}
trap cleanup EXIT
