#!/usr/bin/env bash
# SCP through jump host (OpenSSH 7.3+):
scp -o ProxyJump=user@bastion localfile.tar.gz target-user@internal:/tmp/

# Download from internal server:
scp -o ProxyJump=user@bastion target-user@internal:/var/log/app.log ./

# Recursive directory copy:
scp -r -o ProxyJump=user@bastion ./deploy/ target-user@internal:/opt/app/

# rsync through jump host (faster for large transfers):
rsync -avz -e 'ssh -J user@bastion' ./src/ target-user@internal:/opt/src/

# Pipe tar through SSH (preserves permissions, fastest for many files):
tar czf - ./project/ | \
    ssh -J user@bastion target-user@internal 'tar xzf - -C /opt/'
