#!/usr/bin/env bash
# Dynamic forward — creates SOCKS5 proxy
ssh -D 1080 user@box-a

# Configure proxychains
echo "socks5 127.0.0.1 1080" >> /etc/proxychains4.conf

# Now route any tool through the pivot
proxychains4 nmap -sT -Pn 10.10.20.0/24
proxychains4 curl http://10.10.20.50:9200/_cat/indices
