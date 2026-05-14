#!/usr/bin/env bash
# Install and run a DNS leak test
# Method 1: Check what DNS server you're using
dig +short whoami.akamai.net
# Should NOT return coffee shop's DNS resolver IP

# Method 2: Use an online test through the proxy
curl --socks5 localhost:1080 https://dnsleaktest.com/
