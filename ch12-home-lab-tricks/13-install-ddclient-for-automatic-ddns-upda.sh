#!/usr/bin/env bash
# Install ddclient for automatic DDNS updates
apt install ddclient

# /etc/ddclient.conf (example using Cloudflare — adjust for your DNS provider)
protocol=cloudflare
use=web, web=checkip.dyndns.com
zone=yourdomain.com
login=your-email@example.com
password='your-api-token'
home.yourdomain.com
