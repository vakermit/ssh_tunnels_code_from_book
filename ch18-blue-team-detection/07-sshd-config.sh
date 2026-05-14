#!/usr/bin/env bash
# sshd_config
# Disable all TCP forwarding (both -L and -R)
AllowTcpForwarding no

# Or be more granular:
AllowTcpForwarding local    # Allow -L but not -R
AllowTcpForwarding remote   # Allow -R but not -L (unusual)
