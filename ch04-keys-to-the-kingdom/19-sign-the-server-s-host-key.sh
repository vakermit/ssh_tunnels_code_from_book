#!/usr/bin/env bash
# Sign the server's host key:
ssh-keygen -s /etc/ssh/ca_key \
  -I "webserver.example.com" \
  -h \
  -n webserver.example.com,192.168.1.100 \
  -V +52w \
  /etc/ssh/ssh_host_ed25519_key.pub
