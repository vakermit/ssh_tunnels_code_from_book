#!/usr/bin/env bash
# On the SSH server, in /etc/ssh/sshd_config:
GatewayPorts yes           # Allow binding to all interfaces
# OR
GatewayPorts clientspecified  # Let the client choose the bind address
