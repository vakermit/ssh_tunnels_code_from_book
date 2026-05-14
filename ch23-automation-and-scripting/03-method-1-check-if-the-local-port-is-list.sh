#!/usr/bin/env bash
# Method 1: Check if the local port is listening (fast but imprecise)
# This tells you SOMETHING is on that port — not necessarily your tunnel
nc -z localhost 15432

# Method 2: SSH control socket check (reliable, no network traffic)
# Requires -M -S when establishing the tunnel
ssh -S /tmp/ssh-tunnels/prod-db.sock -O check dummy

# Method 3: Actually push data through the tunnel (slowest but most accurate)
# This proves end-to-end connectivity
timeout 5 bash -c "echo 'SELECT 1' | psql -h localhost -p 15432 -U readonly postgres"

# Method 4: Check process is alive AND port is bound (good middle ground)
check_tunnel() {
    local pid_file="$1"
    local port="$2"
    [[ -f "$pid_file" ]] || return 1
    kill -0 "$(cat "$pid_file")" 2>/dev/null || return 1
    nc -z localhost "$port" 2>/dev/null || return 1
    return 0
}
