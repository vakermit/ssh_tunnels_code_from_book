#!/usr/bin/env bash
# Server config (/etc/dns2tcpd.conf):
listen = 0.0.0.0
port = 53
user = nobody
chroot = /tmp
domain = t.example.com
resources = ssh:127.0.0.1:22, http:127.0.0.1:80

# Start server:
dns2tcpd -f /etc/dns2tcpd.conf

# Client:
dns2tcpc -z t.example.com -r ssh -l 2222 your-dns-server
# Now: ssh -p 2222 user@localhost
