#!/usr/bin/env bash
# Authenticate
boundary authenticate oidc -auth-method-id ampw_1234567890

# Create a session to a target (dynamic credential injection)
boundary connect ssh -target-id ttcp_1234567890

# Boundary injects credentials, records the session, and enforces policies
# No need to distribute SSH keys or manage authorized_keys
