#!/usr/bin/env bash
# Add these ONLY if you have clients that can't do modern crypto
# Append to the strict lists above:

KexAlgorithms ...,diffie-hellman-group16-sha512,diffie-hellman-group14-sha256
Ciphers ...,aes256-ctr,aes192-ctr
MACs ...,hmac-sha2-512,hmac-sha2-256
HostKeyAlgorithms ...,rsa-sha2-256
