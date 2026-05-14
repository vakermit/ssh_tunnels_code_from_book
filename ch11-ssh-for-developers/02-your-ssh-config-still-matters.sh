#!/usr/bin/env bash
# Your SSH config still matters
Host jetbrains-dev
    HostName dev.internal.company.com
    User dev
    ProxyJump bastion.company.com
    # JetBrains needs these ports for its protocol
    LocalForward 63342 localhost:63342
