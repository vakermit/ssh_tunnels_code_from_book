#!/usr/bin/env bash
# /etc/ssh/sshd_config — Cryptographic hardening

# Key exchange: post-quantum hybrid + curve25519
KexAlgorithms sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org

# Ciphers: AEAD only
Ciphers chacha20-poly1305@openssh.com,aes256-gcm@openssh.com,aes128-gcm@openssh.com

# MACs: ETM variants only (encrypt-then-MAC)
MACs hmac-sha2-512-etm@openssh.com,hmac-sha2-256-etm@openssh.com

# Host keys: prefer ED25519, allow RSA for compatibility
# (single line in sshd_config — shown wrapped here for readability)
HostKeyAlgorithms ssh-ed25519-cert-v01@openssh.com,\
sk-ssh-ed25519-cert-v01@openssh.com,ssh-ed25519,\
sk-ssh-ed25519@openssh.com,\
rsa-sha2-512-cert-v01@openssh.com,rsa-sha2-512,rsa-sha2-256

# Accepted public key types
# (single line in sshd_config — shown wrapped here for readability)
PubkeyAcceptedAlgorithms ssh-ed25519-cert-v01@openssh.com,\
sk-ssh-ed25519-cert-v01@openssh.com,ssh-ed25519,\
sk-ssh-ed25519@openssh.com,\
rsa-sha2-512-cert-v01@openssh.com,rsa-sha2-512,rsa-sha2-256

# Host key files (remove weak ones)
HostKey /etc/ssh/ssh_host_ed25519_key
HostKey /etc/ssh/ssh_host_rsa_key
