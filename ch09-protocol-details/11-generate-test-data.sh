#!/usr/bin/env bash
# Generate test data:
dd if=/dev/urandom of=/tmp/testdata bs=1M count=100

# Test each cipher:
for cipher in aes256-gcm@openssh.com chacha20-poly1305@openssh.com aes256-ctr aes128-gcm@openssh.com; do
    echo "=== $cipher ==="
    time scp -c $cipher /tmp/testdata server:/dev/null
done
