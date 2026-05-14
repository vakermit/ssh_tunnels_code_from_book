#!/usr/bin/env bash
sudo iptables -I INPUT -p tcp --dport 5432 -j ACCEPT
# or for firewalld:
sudo firewall-cmd --add-port=5432/tcp
