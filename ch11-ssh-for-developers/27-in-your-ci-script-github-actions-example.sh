#!/usr/bin/env bash
# In your CI script (GitHub Actions example)
- name: Deploy
  run: |
    ssh deploy@production << 'EOF'
      cd /opt/app
      git pull origin main
      docker compose pull
      docker compose up -d --remove-orphans
      docker system prune -f
    EOF
