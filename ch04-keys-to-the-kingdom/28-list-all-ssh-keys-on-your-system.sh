#!/usr/bin/env bash
# List all SSH keys on your system:
find ~/.ssh -name "id_*" -not -name "*.pub" | while read key; do
    echo "=== $key ==="
    ssh-keygen -l -f "$key"
    stat -c "%A %U %G %y" "$key" 2>/dev/null || stat -f "%Sp %Su %Sg %Sm" "$key"
    echo
done

# Check for weak keys:
find ~/.ssh -name "id_rsa*" -not -name "*.pub" | while read key; do
    bits=$(ssh-keygen -l -f "$key" | awk '{print $1}')
    if [ "$bits" -lt 2048 ]; then
        echo "WEAK KEY: $key ($bits bits)"
    fi
done

# Check permissions:
ls -la ~/.ssh/
# Everything should be owned by you, private keys should be 600
