#!/bin/bash
# /usr/local/bin/tunnel-healthcheck.sh

SERVICES=("8123:Home Assistant" "8080:Nextcloud" "3000:Grafana")

for entry in "${SERVICES[@]}"; do
    port="${entry%%:*}"
    name="${entry#*:}"
    
    if ! nc -z localhost "$port" 2>/dev/null; then
        echo "ALERT: $name tunnel (port $port) is DOWN" | \
            mail -s "Tunnel Alert: $name" your@email.com
    fi
done
