#!/usr/bin/env bash
# Temporary workaround (legacy device):
ssh -o KexAlgorithms=+diffie-hellman-group1-sha1 user@legacy-host
# Permanent (but track the risk):
# Host legacy-host
#     KexAlgorithms +diffie-hellman-group1-sha1
#     HostKeyAlgorithms +ssh-rsa
