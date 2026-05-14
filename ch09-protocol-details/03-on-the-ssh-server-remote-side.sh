#!/usr/bin/env bash
# On the SSH server (remote side):
socat TCP-LISTEN:5000,reuseaddr,fork UDP:target-dns:53

# SSH tunnel (local forward, as usual):
ssh -L 5000:localhost:5000 server.example.com

# On your laptop (client side):
socat UDP-LISTEN:1053,reuseaddr,fork TCP:localhost:5000
