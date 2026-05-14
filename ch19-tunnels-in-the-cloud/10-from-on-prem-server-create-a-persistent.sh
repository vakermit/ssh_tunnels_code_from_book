#!/usr/bin/env bash
# From on-prem server, create a persistent tunnel to cloud:
autossh -M 0 -N \
    -o "ServerAliveInterval 30" \
    -o "ServerAliveCountMax 3" \
    -L 0.0.0.0:9090:prometheus.internal:9090 \
    -L 0.0.0.0:3000:grafana.internal:3000 \
    -i /opt/keys/cloud-bastion.pem \
    ec2-user@bastion.cloud.company.com
