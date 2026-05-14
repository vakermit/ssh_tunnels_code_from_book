#!/usr/bin/env bash
# Step 1: Create TCP tunnel through SSH
ssh -L 5353:localhost:5353 user@remote-host -N &

# Step 2: On remote host — relay TCP→UDP with socat
# (run this on the remote host, or use RemoteCommand)
ssh user@remote-host \
    'socat TCP-LISTEN:5353,fork,reuseaddr UDP:target-dns-server:53 &'

# Step 3: On local machine — relay UDP→TCP with socat
socat UDP-LISTEN:1053,fork,reuseaddr TCP:127.0.0.1:5353 &

# Now UDP queries to localhost:1053 traverse the SSH tunnel
# to the remote DNS server
dig @127.0.0.1 -p 1053 example.com
