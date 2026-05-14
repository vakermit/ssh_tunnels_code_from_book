#!/usr/bin/env bash
# Configure step-ca to trust your OIDC provider
step ca provisioner add okta --type OIDC \
    --client-id "0oa1234567890abcdef" \
    --configuration-endpoint "https://yourcompany.okta.com/.well-known/openid-configuration" \
    --listen-address ":10000" \
    --group "ssh-users"

# User flow:
step ssh login user@company.com
# 1. Opens browser → Okta login page
# 2. User authenticates (password + MFA or passwordless)
# 3. Okta returns OIDC token to step-ca
# 4. step-ca validates token and issues SSH certificate
# 5. Certificate is stored locally

# Now SSH works seamlessly:
ssh server.internal
# Uses the certificate — no key, no password, no prompt
