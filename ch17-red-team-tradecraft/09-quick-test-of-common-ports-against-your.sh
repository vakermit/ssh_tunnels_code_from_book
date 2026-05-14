#!/usr/bin/env bash
# Quick test of common ports against your external server
for port in 80 443 8080 8443 53 993 995 587 465 22; do
    (echo >/dev/tcp/your-server/$port) 2>/dev/null && echo "Port $port: OPEN" || echo "Port $port: BLOCKED"
done

# Or with ncat (more reliable, with timeout)
for port in 80 443 8080 8443 53 993 995 587 465 22; do
    timeout 3 ncat -z your-server $port 2>/dev/null && echo "$port open" || echo "$port closed"
done
