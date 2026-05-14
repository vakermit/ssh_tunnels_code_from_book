#!/usr/bin/env bash
# sshd_config - force all users into a restricted shell
ForceCommand /usr/local/bin/restricted-shell.sh

# Or per-user with Match blocks:
Match User deploy
    ForceCommand /usr/local/bin/deploy-only.sh
    AllowTcpForwarding no
    PermitTunnel no
    X11Forwarding no
