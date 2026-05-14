#!/bin/bash
# dev-tunnels — bring up all development tunnels

TUNNEL_PID_FILE="/tmp/dev-tunnels.pid"

start() {
    if [ -f "$TUNNEL_PID_FILE" ] && kill -0 $(cat "$TUNNEL_PID_FILE") 2>/dev/null; then
        echo "Tunnels already running (PID $(cat $TUNNEL_PID_FILE))"
        return
    fi
    
    ssh -f -N \
        -L 15432:pg.internal:5432 \
        -L 16379:redis.internal:6379 \
        -L 19200:elasticsearch.internal:9200 \
        -o ServerAliveInterval=30 \
        -o ExitOnForwardFailure=yes \
        bastion-prod
    
    # ssh -f forks itself, so $! won't work. Find the PID by pattern.
    pgrep -f "ssh.*15432.*bastion-prod" > "$TUNNEL_PID_FILE"
    echo "Tunnels up. PG=15432, Redis=16379, ES=19200"
}

stop() {
    if [ -f "$TUNNEL_PID_FILE" ]; then
        kill $(cat "$TUNNEL_PID_FILE") 2>/dev/null
        rm "$TUNNEL_PID_FILE"
        echo "Tunnels down."
    fi
}

case "$1" in
    start) start ;;
    stop)  stop ;;
    *)     echo "Usage: dev-tunnels {start|stop}" ;;
esac
