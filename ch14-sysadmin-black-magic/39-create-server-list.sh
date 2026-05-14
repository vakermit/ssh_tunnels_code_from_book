#!/usr/bin/env bash
# Create server list
echo -e "workstation\nbroken-server" > /tmp/servers.txt

# Health check all servers
cat /tmp/servers.txt | while read server; do
    echo -n "${server}: "
    ssh -o ConnectTimeout=5 "$server" "uptime" 2>&1 || echo "UNREACHABLE"
done
