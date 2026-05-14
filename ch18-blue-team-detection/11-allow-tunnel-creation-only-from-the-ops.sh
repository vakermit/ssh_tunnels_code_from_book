#!/usr/bin/env bash
# Allow tunnel creation only from the ops team, only to specific destinations
Match Group ops
    AllowTcpForwarding yes
    PermitOpen db-server:5432 cache-server:6379
    
Match Group developers  
    AllowTcpForwarding local
    PermitOpen dev-db:5432
    
Match Group contractors
    AllowTcpForwarding no
    PermitTunnel no
    X11Forwarding no
    ForceCommand /bin/bash --restricted

# Restrict by source network
Match Address 10.0.0.0/8
    AllowTcpForwarding yes
    
Match Address *,!10.0.0.0/8
    AllowTcpForwarding no
