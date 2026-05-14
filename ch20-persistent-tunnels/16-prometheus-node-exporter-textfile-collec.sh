#!/usr/bin/env bash
# Prometheus node_exporter textfile collector:
# /var/lib/prometheus/node-exporter/tunnel_status.prom

cat > /var/lib/prometheus/node-exporter/tunnel_status.prom << EOF
# HELP ssh_tunnel_up Whether the SSH tunnel is up (1) or down (0)
# TYPE ssh_tunnel_up gauge
ssh_tunnel_up{name="prod-db",port="5432"} $(pg_isready -h 127.0.0.1 -p 5432 -t 5 > /dev/null 2>&1 && echo 1 || echo 0)
ssh_tunnel_up{name="prod-redis",port="6379"} $(redis-cli -h 127.0.0.1 -p 6379 PING > /dev/null 2>&1 && echo 1 || echo 0)
ssh_tunnel_up{name="staging-db",port="15432"} $(pg_isready -h 127.0.0.1 -p 15432 -t 5 > /dev/null 2>&1 && echo 1 || echo 0)

# HELP ssh_tunnel_restarts_total Total number of tunnel restarts
# TYPE ssh_tunnel_restarts_total counter
ssh_tunnel_restarts_total{name="prod-db"} $(journalctl -u ssh-tunnel@prod-db --since "today" | grep -c "Started")
ssh_tunnel_restarts_total{name="prod-redis"} $(journalctl -u ssh-tunnel@prod-redis --since "today" | grep -c "Started")
EOF
