#!/usr/bin/env bash
# Create a Certificate Authority (CA) key
ssh-keygen -t ed25519 -f /etc/ssh/ca_host_key -C "company-host-ca"

# Sign a host's key with the CA
ssh-keygen -s /etc/ssh/ca_host_key \
    -I "web-server-01" \
    -h \
    -n web-server-01.prod.internal,web-server-01 \
    -V +52w \
    /etc/ssh/ssh_host_ed25519_key.pub

# On clients, trust the CA instead of individual host keys
# ~/.ssh/known_hosts (or system-wide /etc/ssh/ssh_known_hosts)
@cert-authority *.prod.internal ssh-ed25519 AAAA...<CA-public-key>

# Now ANY server signed by this CA is trusted automatically
# Replace 500 host key entries with ONE CA trust line
