#!/usr/bin/env bash
# Nmap with SOCKS (--proxies supports SOCKS4 and HTTP; use proxychains for SOCKS5)
nmap --proxies socks4://127.0.0.1:1080 -sT -Pn 10.10.20.0/24

# Curl with SOCKS5
curl --socks5-hostname 127.0.0.1:1080 http://10.10.20.50/

# Firefox — set in network preferences or:
# about:config → network.proxy.socks = 127.0.0.1, port 1080

# Chromium/Chrome
chromium --proxy-server="socks5://127.0.0.1:1080"

# wget (doesn't natively support SOCKS — use proxychains or tsocks instead)
proxychains4 wget http://target/

# Impacket tools (most support -proxy)
python3 secretsdump.py -proxy socks5://127.0.0.1:1080 domain/user:pass@10.10.20.10
