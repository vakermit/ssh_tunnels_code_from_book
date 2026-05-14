#!/usr/bin/env bash
# On the bastion host: /etc/ssh/sshd_config

# Only allow the ops team
AllowGroups ops-team

# Force key-based auth
PasswordAuthentication no
PubkeyAuthentication yes

# Allow tunneling (this is what we exploit in red team scenarios)
AllowTcpForwarding yes
PermitTunnel yes
GatewayPorts no

# Log everything
LogLevel VERBOSE

# Session timeout
ClientAliveInterval 300
ClientAliveCountMax 2

# Restrict specific users to jump-only (no shell)
Match User jump-only
    ForceCommand /bin/false
    AllowTcpForwarding yes
    X11Forwarding no
    PermitTTY no
