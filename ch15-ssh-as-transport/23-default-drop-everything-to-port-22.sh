#!/usr/bin/env bash
# Default: drop everything to port 22
iptables -A INPUT -p tcp --dport 22 -j DROP

# Allow established connections (so existing SSH sessions don't die)
iptables -I INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT

# Start knockd
systemctl enable --now knockd
