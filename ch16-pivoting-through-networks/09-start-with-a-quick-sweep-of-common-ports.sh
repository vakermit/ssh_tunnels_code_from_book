#!/usr/bin/env bash
# Start with a quick sweep of common ports on likely hosts
proxychains4 nmap -sT -Pn -n --top-ports 20 10.10.20.1-254 --open -T3

# Once you find live hosts, do a deeper port scan on those
proxychains4 nmap -sT -Pn -n -p- 10.10.20.15 10.10.20.30 10.10.20.100

# Or target specific service ports across the subnet
proxychains4 nmap -sT -Pn -n -p 445,3389,5985,8080,8443 10.10.20.0/24 --open
