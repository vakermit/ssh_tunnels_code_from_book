#!/usr/bin/env bash
# Check if the server is reachable
ssh broken-server "uptime"

# Check nginx status
ssh broken-server "systemctl status nginx"

# Check what's wrong with the config
ssh broken-server "nginx -t"

# Check firewall rules
ssh broken-server "sudo iptables -L -n"
