#!/usr/bin/env bash
# Server: /etc/fwknop/access.conf
SOURCE              ANY
OPEN_PORTS          tcp/22
REQUIRE_SOURCE_ADDRESS  Y
KEY_BASE64          <base64_key>
HMAC_KEY_BASE64     <base64_hmac_key>
FW_ACCESS_TIMEOUT   30

# Client usage:
fwknop -A tcp/22 -D server.example.com
# Wait 1 second, then SSH normally
ssh user@server.example.com
