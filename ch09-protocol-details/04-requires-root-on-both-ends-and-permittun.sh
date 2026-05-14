#!/usr/bin/env bash
# Requires root on both ends and PermitTunnel=yes on server
sudo ssh -w 0:0 root@server.example.com

# Configure the interfaces:
# Local:
sudo ip addr add 10.0.99.1/32 peer 10.0.99.2 dev tun0
sudo ip link set tun0 up

# Remote:
sudo ip addr add 10.0.99.2/32 peer 10.0.99.1 dev tun0
sudo ip link set tun0 up

# Now route UDP traffic through the tunnel:
sudo ip route add 8.8.8.8/32 dev tun0
