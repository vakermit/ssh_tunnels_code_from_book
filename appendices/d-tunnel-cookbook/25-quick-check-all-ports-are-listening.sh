#!/usr/bin/env bash
# Quick check all ports are listening
for port in 5433 6380 8080 9090 3001; do
    echo -n "Port $port: "
    nc -z 127.0.0.1 $port && echo "OK" || echo "FAIL"
done
