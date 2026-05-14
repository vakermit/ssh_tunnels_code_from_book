#!/usr/bin/env bash
# Run a command on multiple hosts
parallel --sshlogin deploy@web1,deploy@web2,deploy@web3 \
    "hostname && uptime"

# Use a hosts file (one host per line)
parallel --sshloginfile hosts.txt "df -h / | tail -1"

# Run different commands on each host (from a file)
parallel --sshlogin deploy@web1 < commands.txt

# Distribute work: process files across multiple hosts
find /data -name "*.log.gz" | \
    parallel --sshlogin deploy@worker1,deploy@worker2,deploy@worker3 \
    --transfer --return {.}.analyzed \
    "zcat {} | python3 analyze.py > {.}.analyzed"

# Collect output organized by host
parallel --sshloginfile hosts.txt --tag "uptime" | sort
