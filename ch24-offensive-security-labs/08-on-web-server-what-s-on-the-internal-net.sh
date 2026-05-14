#!/usr/bin/env bash
# On web server — what's on the internal network?
ip addr show  # See 172.16.1.100 interface
arp -a        # See recently-contacted hosts
cat /etc/hosts  # Admin sometimes puts internal hostnames here
ss -tlnp      # What's listening locally?

# Ping sweep the internal subnet
for i in $(seq 1 254); do
    ping -c 1 -W 1 172.16.1.$i &>/dev/null && echo "172.16.1.$i UP"
done
