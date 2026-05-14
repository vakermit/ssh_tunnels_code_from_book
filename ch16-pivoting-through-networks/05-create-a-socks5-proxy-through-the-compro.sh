#!/usr/bin/env bash
# Create a SOCKS5 proxy through the compromised pivot host
ssh -D 1080 user@pivot1
