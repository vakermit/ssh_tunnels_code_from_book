#!/usr/bin/env bash
# Pipe a local script to execute remotely
cat deploy-script.sh | ssh server "bash -s"

# Pipe data to a remote command
cat database-dump.sql | ssh db-server "mysql -u root mydb"

# Generate a config locally, apply remotely
envsubst < nginx.conf.template | ssh webserver "tee /etc/nginx/sites-available/app.conf && nginx -t && systemctl reload nginx"
