#!/bin/bash
# /usr/local/bin/tunnel-failover-check.sh

PRIMARY_PORT=15432
SECONDARY_PORT=15433
VIP_PORT=5432  # The port applications actually connect to

check_tunnel() {
    local port=$1
    # Try a real PostgreSQL connection (not just TCP)
    pg_isready -h 127.0.0.1 -p "$port" -t 5 > /dev/null 2>&1
    return $?
}

# Determine which tunnel is active
CURRENT=$(iptables -t nat -L PREROUTING -n | grep "dpt:${VIP_PORT}" | awk '{print $NF}' | cut -d: -f2)

if check_tunnel $PRIMARY_PORT; then
    if [ "$CURRENT" != "$PRIMARY_PORT" ]; then
        echo "$(date): Failing BACK to primary tunnel"
        iptables -t nat -R PREROUTING 1 -p tcp --dport $VIP_PORT -j REDIRECT --to-port $PRIMARY_PORT
        logger -t tunnel-failover "Switched to PRIMARY tunnel (port $PRIMARY_PORT)"
    fi
elif check_tunnel $SECONDARY_PORT; then
    if [ "$CURRENT" != "$SECONDARY_PORT" ]; then
        echo "$(date): Failing OVER to secondary tunnel"
        iptables -t nat -R PREROUTING 1 -p tcp --dport $VIP_PORT -j REDIRECT --to-port $SECONDARY_PORT
        logger -t tunnel-failover "Switched to SECONDARY tunnel (port $SECONDARY_PORT)"
    fi
else
    echo "$(date): BOTH tunnels down! Alerting..."
    logger -t tunnel-failover -p daemon.crit "ALL TUNNELS DOWN"
    # Send alert via PagerDuty/Slack/etc
    curl -X POST https://hooks.slack.com/services/xxx/yyy/zzz \
        -d '{"text":"CRITICAL: All SSH tunnels to production DB are down!"}'
fi
