#!/usr/bin/env bash
# You can't directly forward WireGuard's UDP with SSH -L (TCP only).
# Instead, use a UDP-to-TCP wrapper on the remote side (e.g., udp2raw or wstunnel):

# Remote: wrap WireGuard's UDP in TCP
wstunnel server -r 127.0.0.1:51820 --restrict-to 127.0.0.1 -l 0.0.0.0:5555

# SSH tunnel the TCP wrapper port:
ssh -L 5555:wireguard-server.internal:5555 bastion.corp.com

# Local: unwrap TCP back to UDP for WireGuard client
wstunnel client -L udp://51820:127.0.0.1:51820 ws://127.0.0.1:5555
