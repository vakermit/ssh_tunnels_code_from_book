#!/usr/bin/env python3
# Simplified BLESS flow:
# 1. User authenticates to corporate IdP (Okta, etc.)
# 2. Client sends public key + auth token to BLESS Lambda
# 3. Lambda validates token, signs the key with 5-minute TTL
# 4. Client uses the certificate for a single SSH session
# 5. Certificate expires — no cleanup needed

# Example client-side usage after BLESS returns the cert:
ssh -i ~/.ssh/bless_cert -i ~/.ssh/id_ed25519 user@server
