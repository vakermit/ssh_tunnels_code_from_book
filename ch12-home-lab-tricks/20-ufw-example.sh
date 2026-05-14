#!/usr/bin/env bash
# UFW example
ufw default deny incoming
ufw allow 22/tcp          # SSH management
ufw allow 443/tcp         # HTTPS (nginx for your services)
ufw allow 80/tcp          # HTTP (Let's Encrypt renewal)
ufw enable
