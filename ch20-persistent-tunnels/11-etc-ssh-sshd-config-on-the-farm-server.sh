#!/usr/bin/env bash
# /etc/ssh/sshd_config on the farm server:

# Dedicated tunnel user — no shell, no forwarding except reverse
Match User farm-user
    # No shell access
    ForceCommand /bin/false
    
    # Allow reverse tunnels only
    AllowTcpForwarding remote
    
    # Don't allow gateway ports (tunnels only on localhost)
    GatewayPorts no
    
    # No other features
    X11Forwarding no
    PermitTunnel no
    AllowAgentForwarding no
    
    # Restrict which ports can be bound
    # (requires OpenSSH 8.0+ PermitListen directive)
    PermitListen 10000-59999
