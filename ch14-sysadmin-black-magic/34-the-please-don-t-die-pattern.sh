#!/usr/bin/env bash
# The "please don't die" pattern
ssh server "while true; do /opt/app/bin/server || sleep 5; done" &

# Slightly better: nohup + redirect
ssh server "nohup bash -c 'while true; do /opt/app/bin/server 2>&1 | tee -a /var/log/app.log; sleep 5; done' &"

# Actually good: use SSH to deploy a systemd unit
ssh server << 'EOF'
cat > /etc/systemd/system/emergency-app.service << 'UNIT'
[Unit]
Description=Emergency app process
After=network.target

[Service]
ExecStart=/opt/app/bin/server
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable --now emergency-app
EOF
