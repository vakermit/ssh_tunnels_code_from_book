#!/bin/bash
# /usr/local/bin/tunnel-watchdog.sh
# Run via cron every minute

TUNNELS=(
    "prod-db:5432:pg_isready -h 127.0.0.1 -p 5432 -t 5"
    "prod-redis:6379:redis-cli -h 127.0.0.1 -p 6379 PING"
    "staging-db:15432:pg_isready -h 127.0.0.1 -p 15432 -t 5"
)

for tunnel_def in "${TUNNELS[@]}"; do
    IFS=':' read -r name port check_cmd <<< "$tunnel_def"
    
    if ! eval "$check_cmd" > /dev/null 2>&1; then
        echo "$(date): Tunnel $name (port $port) FAILED health check"
        
        # Restart the tunnel service
        systemctl restart "ssh-tunnel@${name}"
        
        # Alert
        logger -t tunnel-watchdog -p daemon.warning "Restarted tunnel: $name"
        
        # If it's been restarted too many times recently, escalate
        RESTART_COUNT=$(journalctl -u "ssh-tunnel@${name}" --since "1 hour ago" | grep -c "Started SSH Tunnel")
        if [ "$RESTART_COUNT" -gt 5 ]; then
            logger -t tunnel-watchdog -p daemon.crit "Tunnel $name restarted $RESTART_COUNT times in 1 hour — escalating"
            # PagerDuty/OpsGenie alert here
        fi
    fi
done
