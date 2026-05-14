#!/usr/bin/env bash
# Limit to 3 new connections per minute per source IP
iptables -A INPUT -p tcp --dport 22 \
    -m state --state NEW -m recent --set --name SSH
iptables -A INPUT -p tcp --dport 22 \
    -m state --state NEW -m recent \
    --update --seconds 60 --hitcount 4 --name SSH -j DROP
iptables -A INPUT -p tcp --dport 22 \
    -m state --state NEW -j ACCEPT
