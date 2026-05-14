#!/usr/bin/env bash
# ~/.ssh/config — EMERGENCY section
# These bypass DNS, load balancers, and bastion hosts

Host emergency-db
    Hostname 10.0.1.50          # Direct IP, not DNS
    Port 22
    User emergency
    IdentityFile ~/.ssh/emergency_ed25519
    LocalForward 5432 localhost:5432
    LocalForward 8080 localhost:8080
    ConnectTimeout 5
    ServerAliveInterval 10

Host emergency-k8s
    Hostname 10.0.2.10
    Port 22
    User emergency
    IdentityFile ~/.ssh/emergency_ed25519
    LocalForward 6443 localhost:6443
    ConnectTimeout 5

Host emergency-monitor
    Hostname 10.0.3.20
    Port 22
    User emergency
    IdentityFile ~/.ssh/emergency_ed25519
    LocalForward 9090 localhost:9090   # Prometheus
    LocalForward 3000 localhost:3000   # Grafana
    ConnectTimeout 5
