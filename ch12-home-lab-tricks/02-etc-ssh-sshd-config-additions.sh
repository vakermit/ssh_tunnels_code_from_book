#!/usr/bin/env bash
# /etc/ssh/sshd_config additions
GatewayPorts clientspecified
ClientAliveInterval 30
ClientAliveCountMax 3

# Restrict the tunnel user
Match User tunnel
    AllowTcpForwarding remote
    X11Forwarding no
    AllowAgentForwarding no
    ForceCommand /bin/false
    PermitOpen none
