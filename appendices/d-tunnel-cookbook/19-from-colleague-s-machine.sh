#!/usr/bin/env bash
# From colleague's machine:
curl http://192.168.1.100:9090/health

# Check who's connected to your forward:
ss -tnp | grep 9090
