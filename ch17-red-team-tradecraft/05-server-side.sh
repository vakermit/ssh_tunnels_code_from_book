#!/usr/bin/env bash
# Server side
# /etc/dns2tcpd.conf
listen = 0.0.0.0
port = 53
user = nobody
chroot = /tmp
domain = t.example.com
resources = ssh:127.0.0.1:22

# Start the server
dns2tcpd -f /etc/dns2tcpd.conf

# Client side
dns2tcpc -r ssh -z t.example.com -l 2222 -d 1 your-dns-server
ssh -p 2222 localhost
