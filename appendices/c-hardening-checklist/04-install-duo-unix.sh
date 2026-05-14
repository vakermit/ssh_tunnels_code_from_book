#!/usr/bin/env bash
# Install duo_unix
# Configure: /etc/duo/pam_duo.conf
[duo]
ikey = INTEGRATION_KEY
skey = SECRET_KEY
host = api-XXXXXXXX.duosecurity.com
pushinfo = yes
autopush = yes

# PAM: /etc/pam.d/sshd
auth required pam_duo.so

# sshd_config
KbdInteractiveAuthentication yes
AuthenticationMethods publickey,keyboard-interactive
UsePAM yes
