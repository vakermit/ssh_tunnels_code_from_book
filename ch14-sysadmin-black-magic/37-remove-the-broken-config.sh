#!/usr/bin/env bash
# Remove the broken config
ssh broken-server "sudo rm /etc/nginx/conf.d/broken.conf"

# Verify config is valid now
ssh broken-server "sudo nginx -t"

# Restart nginx
ssh broken-server "sudo systemctl restart nginx"

# Remove firewall blocks
ssh broken-server "sudo iptables -D INPUT -p tcp --dport 80 -j DROP"
ssh broken-server "sudo iptables -D INPUT -p tcp --dport 443 -j DROP"
