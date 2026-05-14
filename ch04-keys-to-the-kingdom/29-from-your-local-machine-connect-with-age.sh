#!/usr/bin/env bash
# From your local machine, connect with agent forwarding:
ssh -A user@server1

# On server1, check that the agent is available:
[server1]$ echo $SSH_AUTH_SOCK
[server1]$ ssh-add -l    # Should show YOUR keys

# Understand the risk: as root on server1, find all forwarded agents:
[server1]$ sudo find /tmp -name "agent.*" -ls

# Each of those sockets is someone's forwarded agent. Root can use them all.
# This is why agent forwarding to untrusted hosts is dangerous.
