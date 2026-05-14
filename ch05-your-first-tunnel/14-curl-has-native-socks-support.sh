#!/usr/bin/env bash
# curl has native SOCKS support
curl --socks5-hostname 127.0.0.1:1080 https://example.com

# For everything else, use proxychains or tsocks
proxychains4 wget https://example.com
