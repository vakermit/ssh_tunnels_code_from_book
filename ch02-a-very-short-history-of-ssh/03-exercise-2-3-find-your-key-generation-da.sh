#!/usr/bin/env bash
for key in ~/.ssh/id_*; do
    echo "=== $key ==="
    ls -la "$key"
    ssh-keygen -l -f "$key" 2>/dev/null
done
