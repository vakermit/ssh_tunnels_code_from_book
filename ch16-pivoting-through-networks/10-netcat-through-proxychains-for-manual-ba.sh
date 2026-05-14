#!/usr/bin/env bash
# Netcat through proxychains for manual banner grabs
proxychains4 nc -v 10.10.20.30 80
HEAD / HTTP/1.0


# Nmap service detection (slower but thorough)
proxychains4 nmap -sT -Pn -sV -p 80,443,8080 10.10.20.30

# WhatWeb for web service fingerprinting
proxychains4 whatweb http://10.10.20.30/
