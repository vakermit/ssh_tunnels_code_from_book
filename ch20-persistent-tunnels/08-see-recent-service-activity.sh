#!/usr/bin/env bash
# See recent service activity:
journalctl -u ssh-tunnel@prod-db --since "1 hour ago" --no-pager

# Check if systemd has given up (hit StartLimitBurst):
systemctl show ssh-tunnel@prod-db | grep -E "ActiveState|SubState|Result|NRestarts"

# If systemd gave up, you need to reset the failure counter:
systemctl reset-failed ssh-tunnel@prod-db
systemctl start ssh-tunnel@prod-db

# Test the SSH command manually (as the tunnel user):
sudo -u tunnel ssh -v -N \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -o "ExitOnForwardFailure yes" \
    -i /etc/ssh-tunnels/keys/prod-db \
    -L 127.0.0.1:5432:db.production.internal:5432 \
    tunnel-user@bastion.company.com

# Common failures:
# - Permission denied: key file permissions wrong (must be 600)
# - Host key verification: known_hosts file missing or stale
# - Port already in use: ExitOnForwardFailure catches this
# - Network unreachable: check After=network-online.target and DNS
