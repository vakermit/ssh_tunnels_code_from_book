#!/usr/bin/env bash
# /etc/systemd/system/ssh-tunnel-db.service
[Unit]
Description=SSH Tunnel to Production Database
After=network-online.target
Wants=network-online.target
StartLimitIntervalSec=300
StartLimitBurst=5

[Service]
Type=simple
User=tunnel
Group=tunnel
Environment="AUTOSSH_GATETIME=0"
Environment="AUTOSSH_LOGFILE=/var/log/ssh-tunnels/db-tunnel.log"
ExecStart=/usr/bin/autossh -M 0 -N \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -o "ExitOnForwardFailure yes" \
    -o "StrictHostKeyChecking accept-new" \
    -o "UserKnownHostsFile /etc/ssh-tunnels/known_hosts" \
    -i /etc/ssh-tunnels/keys/db-tunnel \
    -L 127.0.0.1:5432:db.production.internal:5432 \
    tunnel-user@bastion.company.com
Restart=always
RestartSec=10

# Security hardening
NoNewPrivileges=yes
ProtectSystem=strict
ProtectHome=yes
ReadWritePaths=/var/log/ssh-tunnels
ReadOnlyPaths=/etc/ssh-tunnels
PrivateTmp=yes

[Install]
WantedBy=multi-user.target
