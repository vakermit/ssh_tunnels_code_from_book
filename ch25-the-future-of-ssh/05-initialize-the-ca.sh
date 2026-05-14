#!/usr/bin/env bash
# Initialize the CA
step ca init --ssh

# Users request certificates:
step ssh certificate "jdoe@example.com" ~/.ssh/id_ed25519 \
    --principal jdoe \
    --principal admin \
    --not-after 8h

# The CA can integrate with your IdP (Okta, Google, Azure AD)
# for automatic provisioning and deprovisioning
