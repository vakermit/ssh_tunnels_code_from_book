#!/usr/bin/env bash
ssh prod-db      # Tunnel to production DB, ready at localhost:15432
ssh staging-api  # Tunnel to staging API, ready at localhost:18080
ssh logs         # SOCKS proxy through the log server
