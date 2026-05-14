#!/usr/bin/env bash
# Check your OpenSSH version
ssh -V

# Test connection with verbose output to see KEX algorithm
ssh -vvv user@host 2>&1 | grep -E "kex:|KEXINIT|KEX algorithm"

# Force only post-quantum KEX (will fail if server doesn't support it)
ssh -o KexAlgorithms=sntrup761x25519-sha512@openssh.com user@host

# Compare connection setup time: classical vs hybrid PQ
time ssh -o KexAlgorithms=curve25519-sha256 user@host "exit"
time ssh -o KexAlgorithms=sntrup761x25519-sha512@openssh.com user@host "exit"
# Note: PQ KEX is slightly slower due to larger key material (~1ms overhead)

# Audit all your SSH connections for PQ readiness:
for host in $(grep "^Host " ~/.ssh/config | awk '{print $2}' | grep -v '*'); do
    echo -n "$host: "
    ssh -v -o BatchMode=yes -o ConnectTimeout=5 "$host" "exit" 2>&1 | \
        grep "kex:" | awk -F': ' '{print $2}'
done
