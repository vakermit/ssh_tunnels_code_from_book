#!/usr/bin/env bash
# On your machine: create a local forward that binds to your LAN IP
ssh -L 192.168.1.100:9090:internal-service.corp:80 user@bastion.company.com -N

# Tell colleague to access: http://192.168.1.100:9090
# They get access to the internal service through YOUR tunnel
