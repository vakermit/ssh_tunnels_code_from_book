#!/usr/bin/env bash
# Prevention — add to ~/.ssh/config:
Host *
    ServerAliveInterval 30
    ServerAliveCountMax 5
    TCPKeepAlive yes
