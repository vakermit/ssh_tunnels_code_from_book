#!/usr/bin/env bash
ssh -R 0.0.0.0:8080:localhost:3000 user@vps.example.com   # Bind to all interfaces
ssh -R \*:8080:localhost:3000 user@vps.example.com          # Same thing, different syntax
