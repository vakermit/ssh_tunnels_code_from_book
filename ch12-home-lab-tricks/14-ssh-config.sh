#!/usr/bin/env bash
# ~/.ssh/config
Host homelab
    # Try direct first (DDNS)
    HostName home.yourdomain.com
    Port 22
    
Host homelab-tunnel
    # Fallback through VPS
    HostName vps-ip
    Port 2222
