#!/usr/bin/env bash
# 1. Ensure you're running OpenSSH 9.0+ (for default PQ KEX)
ssh -V
# OpenSSH_9.x or higher — you're good

# 2. Explicitly prefer the PQ hybrid KEX in your ssh_config
# ~/.ssh/config
Host *
    KexAlgorithms sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org

# 3. On servers, update sshd_config similarly:
KexAlgorithms sntrup761x25519-sha512@openssh.com,curve25519-sha256,curve25519-sha256@libssh.org

# 4. Monitor for ML-DSA key support in OpenSSH releases
# When available, generate PQ-safe keys:
# ssh-keygen -t ml-dsa-65  (expected future syntax)

# 5. Inventory what you're protecting
# If data has >10 year secrecy requirement, add additional encryption layers NOW
# Consider tunneling SSH inside a TLS 1.3 connection using a PQ-safe ciphersuite
