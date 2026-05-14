#!/usr/bin/env bash
# /etc/systemd/system/ssh-tunnel@.service
[Unit]
Description=SSH Tunnel: %i
After=network-online.target
Wants=network-online.target
StartLimitIntervalSec=300
StartLimitBurst=5

[Service]
Type=simple
User=tunnel
Group=tunnel
Environment="AUTOSSH_GATETIME=0"
EnvironmentFile=/etc/ssh-tunnels/conf/%i.env
ExecStart=/bin/sh -c '/usr/bin/autossh -M 0 -N \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -o "ExitOnForwardFailure yes" \
    -i /etc/ssh-tunnels/keys/%i \
    ${TUNNEL_OPTS} \
    ${TUNNEL_USER}@${TUNNEL_HOST}'
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
