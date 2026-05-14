#!/usr/bin/env bash
#
# tunnel-manager.sh — Manage persistent SSH tunnels with health checks and auto-reconnect
# Usage: tunnel-manager.sh [start|stop|status|restart] [tunnel-name|all]
#

set -euo pipefail

# Configuration
TUNNEL_CONFIG_DIR="${HOME}/.ssh/tunnels.d"
TUNNEL_PID_DIR="/tmp/ssh-tunnels"
TUNNEL_LOG_DIR="${HOME}/.local/log/ssh-tunnels"
MAX_RETRIES=10
INITIAL_BACKOFF=2
MAX_BACKOFF=300
HEALTH_CHECK_INTERVAL=30

# Ensure directories exist
mkdir -p "${TUNNEL_PID_DIR}" "${TUNNEL_LOG_DIR}" "${TUNNEL_CONFIG_DIR}"

# Colors for terminal output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log() {
    local level="$1"; shift
    local tunnel_name="${1:-general}"; shift || true
    local msg="$*"
    local timestamp
    timestamp=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[${timestamp}] [${level}] [${tunnel_name}] ${msg}" >> "${TUNNEL_LOG_DIR}/${tunnel_name}.log"
    
    case "${level}" in
        ERROR) echo -e "${RED}[${level}]${NC} ${tunnel_name}: ${msg}" ;;
        WARN)  echo -e "${YELLOW}[${level}]${NC} ${tunnel_name}: ${msg}" ;;
        INFO)  echo -e "${GREEN}[${level}]${NC} ${tunnel_name}: ${msg}" ;;
        *)     echo "[${level}] ${tunnel_name}: ${msg}" ;;
    esac
}

notify() {
    local title="$1"
    local message="$2"
    # macOS notification
    if command -v osascript &>/dev/null; then
        osascript -e "display notification \"${message}\" with title \"SSH Tunnel: ${title}\""
    # Linux notification
    elif command -v notify-send &>/dev/null; then
        notify-send "SSH Tunnel: ${title}" "${message}"
    fi
    # Also send to a webhook if configured
    if [[ -n "${TUNNEL_WEBHOOK_URL:-}" ]]; then
        curl -s -X POST "${TUNNEL_WEBHOOK_URL}" \
            -H "Content-Type: application/json" \
            -d "{\"text\":\"SSH Tunnel [${title}]: ${message}\"}" &>/dev/null &
    fi
}

# Parse a tunnel config file
# Format: KEY=VALUE, one per line
parse_tunnel_config() {
    local config_file="$1"
    # Source the config in a subshell to avoid polluting our environment
    (
        source "${config_file}"
        echo "${TUNNEL_HOST:-}|${TUNNEL_LOCAL_PORT:-}|${TUNNEL_REMOTE_HOST:-}|${TUNNEL_REMOTE_PORT:-}|${TUNNEL_TYPE:-local}|${TUNNEL_SSH_OPTS:-}|${TUNNEL_USER:-}|${TUNNEL_IDENTITY:-}"
    )
}

# Check if a tunnel is alive
check_tunnel_health() {
    local name="$1"
    local pid_file="${TUNNEL_PID_DIR}/${name}.pid"
    
    # Check PID file exists
    if [[ ! -f "${pid_file}" ]]; then
        return 1
    fi
    
    local pid
    pid=$(cat "${pid_file}")
    
    # Check process is running
    if ! kill -0 "${pid}" 2>/dev/null; then
        rm -f "${pid_file}"
        return 1
    fi
    
    # Check SSH control socket is responsive
    local socket="${TUNNEL_PID_DIR}/${name}.sock"
    if [[ -S "${socket}" ]]; then
        if ssh -O check -S "${socket}" dummy 2>/dev/null; then
            return 0
        fi
    fi
    
    # Fallback: check if the local port is actually listening
    local config_file="${TUNNEL_CONFIG_DIR}/${name}.conf"
    if [[ -f "${config_file}" ]]; then
        local config
        config=$(parse_tunnel_config "${config_file}")
        local local_port
        local_port=$(echo "${config}" | cut -d'|' -f2)
        if [[ -n "${local_port}" ]]; then
            if nc -z localhost "${local_port}" 2>/dev/null; then
                return 0
            fi
        fi
    fi
    
    return 1
}

# Establish a single tunnel with retry logic
start_tunnel() {
    local name="$1"
    local config_file="${TUNNEL_CONFIG_DIR}/${name}.conf"
    
    if [[ ! -f "${config_file}" ]]; then
        log ERROR "${name}" "Config file not found: ${config_file}"
        return 1
    fi
    
    # Check if already running
    if check_tunnel_health "${name}"; then
        log INFO "${name}" "Already running and healthy"
        return 0
    fi
    
    local config
    config=$(parse_tunnel_config "${config_file}")
    
    local host remote_host remote_port local_port tunnel_type ssh_opts user identity
    IFS='|' read -r host local_port remote_host remote_port tunnel_type ssh_opts user identity <<< "${config}"
    
    local ssh_user=""
    [[ -n "${user}" ]] && ssh_user="${user}@"
    
    local identity_opt=""
    [[ -n "${identity}" ]] && identity_opt="-i ${identity}"
    
    local socket="${TUNNEL_PID_DIR}/${name}.sock"
    
    # Build the SSH command
    local ssh_cmd="ssh -f -N -M -S ${socket}"
    ssh_cmd+=" -o ServerAliveInterval=15"
    ssh_cmd+=" -o ServerAliveCountMax=3"
    ssh_cmd+=" -o ExitOnForwardFailure=yes"
    ssh_cmd+=" -o ConnectTimeout=10"
    ssh_cmd+=" -o StrictHostKeyChecking=accept-new"
    
    [[ -n "${identity_opt}" ]] && ssh_cmd+=" ${identity_opt}"
    [[ -n "${ssh_opts}" ]] && ssh_cmd+=" ${ssh_opts}"
    
    case "${tunnel_type}" in
        local)
            ssh_cmd+=" -L ${local_port}:${remote_host}:${remote_port}"
            ;;
        remote)
            ssh_cmd+=" -R ${remote_port}:${remote_host}:${local_port}"
            ;;
        dynamic)
            ssh_cmd+=" -D ${local_port}"
            ;;
    esac
    
    ssh_cmd+=" ${ssh_user}${host}"
    
    # Retry loop with exponential backoff
    local attempt=0
    local backoff=${INITIAL_BACKOFF}
    
    while (( attempt < MAX_RETRIES )); do
        attempt=$((attempt + 1))
        log INFO "${name}" "Connection attempt ${attempt}/${MAX_RETRIES}"
        
        # shellcheck disable=SC2086
        if eval ${ssh_cmd}; then
            # Get the PID of the backgrounded SSH process
            local pid
            pid=$(ssh -S "${socket}" -O check dummy 2>&1 | sed -n 's/.*pid=\([0-9]*\).*/\1/p' || pgrep -f "ssh.*-S ${socket}" | head -1)
            
            if [[ -n "${pid}" ]]; then
                echo "${pid}" > "${TUNNEL_PID_DIR}/${name}.pid"
                log INFO "${name}" "Connected successfully (PID: ${pid})"
                notify "${name}" "Tunnel established (attempt ${attempt})"
                return 0
            fi
        fi
        
        if (( attempt < MAX_RETRIES )); then
            log WARN "${name}" "Failed, retrying in ${backoff}s..."
            sleep "${backoff}"
            backoff=$((backoff * 2))
            (( backoff > MAX_BACKOFF )) && backoff=${MAX_BACKOFF}
        fi
    done
    
    log ERROR "${name}" "Failed after ${MAX_RETRIES} attempts"
    notify "${name}" "FAILED: Could not establish tunnel after ${MAX_RETRIES} attempts"
    return 1
}

# Stop a tunnel
stop_tunnel() {
    local name="$1"
    local socket="${TUNNEL_PID_DIR}/${name}.sock"
    local pid_file="${TUNNEL_PID_DIR}/${name}.pid"
    
    # Try graceful shutdown via control socket
    if [[ -S "${socket}" ]]; then
        ssh -S "${socket}" -O exit dummy 2>/dev/null && {
            log INFO "${name}" "Stopped via control socket"
            rm -f "${pid_file}" "${socket}"
            return 0
        }
    fi
    
    # Fallback: kill the process
    if [[ -f "${pid_file}" ]]; then
        local pid
        pid=$(cat "${pid_file}")
        if kill -0 "${pid}" 2>/dev/null; then
            kill "${pid}"
            sleep 1
            kill -0 "${pid}" 2>/dev/null && kill -9 "${pid}"
            log INFO "${name}" "Stopped (killed PID ${pid})"
        fi
        rm -f "${pid_file}"
    fi
    
    rm -f "${socket}"
}

# Show status of all tunnels
show_status() {
    local name="${1:-}"
    
    if [[ -n "${name}" ]]; then
        if check_tunnel_health "${name}"; then
            log INFO "${name}" "HEALTHY"
        else
            log ERROR "${name}" "DOWN"
        fi
        return
    fi
    
    echo "═══════════════════════════════════════════════════"
    echo " SSH Tunnel Status"
    echo "═══════════════════════════════════════════════════"
    printf "%-20s %-8s %-10s %s\n" "NAME" "STATUS" "PID" "PORT"
    echo "───────────────────────────────────────────────────"
    
    for config_file in "${TUNNEL_CONFIG_DIR}"/*.conf; do
        [[ -f "${config_file}" ]] || continue
        local tname
        tname=$(basename "${config_file}" .conf)
        local config
        config=$(parse_tunnel_config "${config_file}")
        local local_port
        local_port=$(echo "${config}" | cut -d'|' -f2)
        local pid="—"
        local status
        
        if check_tunnel_health "${tname}"; then
            status="${GREEN}UP${NC}"
            [[ -f "${TUNNEL_PID_DIR}/${tname}.pid" ]] && pid=$(cat "${TUNNEL_PID_DIR}/${tname}.pid")
        else
            status="${RED}DOWN${NC}"
        fi
        
        printf "%-20s ${status}%-2s %-10s %s\n" "${tname}" "" "${pid}" "${local_port}"
    done
    echo "═══════════════════════════════════════════════════"
}

# Watchdog: continuously monitor and reconnect
watchdog() {
    log INFO "watchdog" "Starting watchdog (interval: ${HEALTH_CHECK_INTERVAL}s)"
    
    while true; do
        for config_file in "${TUNNEL_CONFIG_DIR}"/*.conf; do
            [[ -f "${config_file}" ]] || continue
            local name
            name=$(basename "${config_file}" .conf)
            
            if ! check_tunnel_health "${name}"; then
                log WARN "${name}" "Health check failed, reconnecting..."
                stop_tunnel "${name}" 2>/dev/null
                start_tunnel "${name}" &
            fi
        done
        sleep "${HEALTH_CHECK_INTERVAL}"
    done
}

# Main command dispatcher
case "${1:-help}" in
    start)
        if [[ "${2:-}" == "all" ]]; then
            for f in "${TUNNEL_CONFIG_DIR}"/*.conf; do
                [[ -f "$f" ]] || continue
                start_tunnel "$(basename "$f" .conf)" &
            done
            wait
        else
            start_tunnel "${2:?Usage: $0 start <name|all>}"
        fi
        ;;
    stop)
        if [[ "${2:-}" == "all" ]]; then
            for f in "${TUNNEL_CONFIG_DIR}"/*.conf; do
                [[ -f "$f" ]] || continue
                stop_tunnel "$(basename "$f" .conf)"
            done
        else
            stop_tunnel "${2:?Usage: $0 stop <name|all>}"
        fi
        ;;
    status)
        show_status "${2:-}"
        ;;
    restart)
        stop_tunnel "${2:?Usage: $0 restart <name|all>}"
        sleep 1
        start_tunnel "$2"
        ;;
    watchdog)
        watchdog
        ;;
    *)
        echo "Usage: $0 {start|stop|status|restart|watchdog} [tunnel-name|all]"
        exit 1
        ;;
esac
