#!/bin/bash
# fleet-health.sh — Quick health check across all servers

SERVERS=$(cat /etc/ansible/hosts | grep -v "^\[" | grep -v "^$" | grep -v "^#")
PARALLEL=20

health_check() {
    local server=$1
    local result
    result=$(ssh -o ConnectTimeout=5 -o BatchMode=yes "$server" \
        "echo OK:$(hostname):$(uptime -p):$(df -h / | tail -1 | awk '{print $5}'):$(free -m | awk '/Mem/{printf \"%.0f%%\", $3/$2*100}')" 2>&1)
    
    if [[ $result == OK:* ]]; then
        echo "✓ $result"
    else
        echo "✗ FAIL:${server}:${result}"
    fi
}

export -f health_check

echo "=== Fleet Health Check $(date) ==="
echo "$SERVERS" | parallel -j "$PARALLEL" health_check
echo "=== Complete ==="
