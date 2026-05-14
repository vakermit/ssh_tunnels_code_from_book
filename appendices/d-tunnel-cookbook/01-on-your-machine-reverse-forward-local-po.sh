#!/usr/bin/env bash
# On your machine: reverse-forward local port 3000 to your VPS port 8080
ssh -R 0.0.0.0:8080:localhost:3000 user@your-vps.example.com
