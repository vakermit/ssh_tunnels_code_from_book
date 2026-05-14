#!/usr/bin/env bash
# 1. Ensure SSH listens on port 443
grep "Port 443" /etc/ssh/sshd_config || echo "Port 443" >> /etc/ssh/sshd_config

# 2. Install sslh if you need HTTPS on the same port
apt install sslh

# 3. Install wstunnel for WebSocket fallback
wget https://github.com/erebe/wstunnel/releases/latest/download/wstunnel_linux_amd64
chmod +x wstunnel_linux_amd64 && mv wstunnel_linux_amd64 /usr/local/bin/wstunnel

# 4. Set up a fail2ban rule for port 443
# (You'll get scanned — everyone scans 443)

# 5. Verify from a phone or separate connection
ssh -p 443 user@your-server.com "echo 'Port 443 works'"
