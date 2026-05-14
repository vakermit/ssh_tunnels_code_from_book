#!/usr/bin/env bash
# Run a command on 50 servers simultaneously
cat server-list.txt | parallel -j 20 "ssh {} 'apt update && apt upgrade -y'"

# With progress and job logging
parallel --joblog /tmp/parallel.log --progress -j 10 \
    ssh {} "systemctl restart app" ::: $(cat server-list.txt)
