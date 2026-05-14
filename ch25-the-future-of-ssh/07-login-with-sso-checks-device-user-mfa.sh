#!/usr/bin/env bash
# Login with SSO (checks device, user, MFA)
tsh login --proxy=teleport.corp.com

# List accessible hosts (filtered by your role and device posture)
tsh ls

# Connect — Teleport issues a short-lived cert and proxies the connection
tsh ssh user@server-name

# Tunneling through Teleport's proxy:
tsh ssh -L 5432:database.internal:5432 user@bastion

# Every session is recorded, auditable, and subject to RBAC
