#!/usr/bin/env bash
# 1. Set up SSH tunnel to remote database
ssh -L 5432:localhost:5432 -N -f user@server

# 2. Connect through tunnel
psql -h localhost -p 5432 -U postgres -c "SELECT 1;"

# 3. Measure latency through tunnel
time psql -h localhost -p 5432 -U postgres -c "SELECT pg_sleep(0); SELECT 1;" > /dev/null

# 4. For comparison (if DB has TLS): direct TLS connection
time psql "host=server port=5432 sslmode=require" -c "SELECT pg_sleep(0); SELECT 1;" > /dev/null

# 5. Kill the tunnel
pkill -f "ssh.*-L 5432"
