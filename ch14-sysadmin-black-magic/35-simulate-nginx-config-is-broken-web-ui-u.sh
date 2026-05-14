#!/usr/bin/env bash
# Simulate: nginx config is broken, web UI unreachable
# (Run on broken-server)
sudo bash -c 'echo "invalid { config;" > /etc/nginx/conf.d/broken.conf'
sudo systemctl restart nginx  # This will fail

# Simulate: firewall blocking web ports (but not SSH)
sudo iptables -A INPUT -p tcp --dport 80 -j DROP
sudo iptables -A INPUT -p tcp --dport 443 -j DROP
