#!/usr/bin/env bash
ssh -f -N -T -o ServerAliveInterval=30 -o ServerAliveCountMax=3 \
    -L 5432:db.internal:5432 -D 1080 \
    -J jump@bastion.example.com \
    -i ~/.ssh/id_prod deploy@app-server.internal
