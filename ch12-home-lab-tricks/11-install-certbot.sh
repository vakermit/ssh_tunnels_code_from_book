#!/usr/bin/env bash
# Install certbot
apt install certbot python3-certbot-nginx

# Get a wildcard cert (requires DNS challenge)
certbot certonly --manual --preferred-challenges dns \
    -d "yourdomain.com" -d "*.yourdomain.com"

# Or per-subdomain with HTTP challenge (easier, but one cert per service)
certbot --nginx -d ha.yourdomain.com -d cloud.yourdomain.com -d grafana.yourdomain.com
