#!/usr/bin/env bash
sudo systemctl enable ssh-tunnel@prod-db
sudo systemctl enable ssh-tunnel@prod-redis
sudo systemctl enable ssh-tunnel@staging-all
sudo systemctl start ssh-tunnel@prod-db ssh-tunnel@prod-redis ssh-tunnel@staging-all

# Status of all tunnels:
sudo systemctl list-units 'ssh-tunnel@*'
