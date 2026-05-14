#!/usr/bin/env bash
# Install
apt install libpam-google-authenticator

# Configure PAM: /etc/pam.d/sshd
# Add at the end:
auth required pam_google_authenticator.so nullok

# sshd_config
KbdInteractiveAuthentication yes
AuthenticationMethods publickey,keyboard-interactive
# Requires key + TOTP code

# User setup
google-authenticator -t -d -f -r 3 -R 30 -w 3
