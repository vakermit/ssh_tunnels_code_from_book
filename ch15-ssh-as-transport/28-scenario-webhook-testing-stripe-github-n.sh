#!/usr/bin/env bash
# Scenario: webhook testing — Stripe/GitHub needs to reach your local server
# (See Chapter 12 for reverse tunnel details)

# Expose local port 3000 on your cloud server
ssh -R 8080:localhost:3000 your-server

# Configure webhook to point to: https://your-server.com:8080
# Traffic flows: Stripe → your-server:8080 → SSH tunnel → localhost:3000
