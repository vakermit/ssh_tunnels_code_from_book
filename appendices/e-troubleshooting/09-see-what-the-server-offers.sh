#!/usr/bin/env bash
# See what the server offers:
ssh -v user@host 2>&1 | grep "peer server KEXINIT"
# Or scan it:
nmap --script ssh2-enum-algos -p 22 host
# Add the legacy cipher:
ssh -c +aes256-ctr user@host
