#!/usr/bin/env bash
# Test connectivity without shell
ssh -o ConnectTimeout=5 -o BatchMode=yes user@host 'echo ok'

# Show negotiated algorithms
ssh -v user@host 2>&1 | grep -E "^debug1: (kex|cipher|MAC|compression)"

# Show which config file options apply
ssh -G user@host

# Test if agent has keys
ssh-add -l

# Verify server host key fingerprint
ssh-keygen -lf <(ssh-keyscan -t ed25519 host 2>/dev/null)

# Check authorized_keys permissions
ssh user@host 'stat -c "%a %U" ~/.ssh ~/.ssh/authorized_keys'

# Monitor active connections
ss -tnp | grep ssh     # Linux
lsof -i :22            # macOS

# Count active tunnels
ssh -S /tmp/ctl -O check host 2>&1
