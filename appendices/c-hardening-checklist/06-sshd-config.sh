#!/usr/bin/env bash
# sshd_config
AuthenticationMethods publickey,publickey
# First pubkey: regular SSH key
# Second pubkey: FIDO2 key (requires touch)

# Alternative: key + password + TOTP
AuthenticationMethods publickey,keyboard-interactive:pam
