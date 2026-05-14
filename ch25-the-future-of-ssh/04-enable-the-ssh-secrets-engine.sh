#!/usr/bin/env bash
# Enable the SSH secrets engine
vault secrets enable -path=ssh-client-signer ssh

# Configure the CA
vault write ssh-client-signer/config/ca generate_signing_key=true

# Create a role for developers
vault write ssh-client-signer/roles/developer - <<EOF
{
  "algorithm_signer": "default",
  "allow_user_certificates": true,
  "allowed_users": "*",
  "allowed_extensions": "permit-pty,permit-port-forwarding",
  "default_extensions": {"permit-pty": "", "permit-port-forwarding": ""},
  "key_type": "ca",
  "default_user": "deploy",
  "ttl": "8h",
  "max_ttl": "24h"
}
EOF

# Developer signs their key (self-service!)
vault write ssh-client-signer/sign/developer \
    public_key=@$HOME/.ssh/id_ed25519.pub \
    valid_principals="jdoe" \
    ttl="8h"
# Returns a signed certificate valid for 8 hours
