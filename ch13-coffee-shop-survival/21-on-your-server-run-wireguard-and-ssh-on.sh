#!/usr/bin/env bash
# On your server, run WireGuard AND SSH on 443
# Use sslh to multiplex:
# - WireGuard traffic → WireGuard interface
# - SSH traffic → OpenSSH
# - HTTPS traffic → nginx/web server

# When WireGuard is blocked (or your phone's VPN breaks):
# Fall back to SSH tunnel from your laptop
