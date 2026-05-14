#!/usr/bin/env bash
# Check what your client offers:
ssh -Q cipher

# Check what a server accepts:
nmap --script ssh2-enum-algos -p 22 target.com
