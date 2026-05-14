#!/usr/bin/env bash
# Clone using the deploy key
git clone git@github.com-deploy-myapp:company/myapp.git /var/www/myapp

# Automated pull script (cron or webhook-triggered)
cd /var/www/myapp && git pull
