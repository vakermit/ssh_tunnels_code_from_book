#!/usr/bin/env bash
# Create SOCKS proxy:
ssh -D 1080 -N trusted-server.example.com

# On macOS, set system SOCKS proxy:
networksetup -setsocksproxy "Wi-Fi" localhost 1080
networksetup -setsocksproxystate "Wi-Fi" on

# Don't forget to undo it when done:
networksetup -setsocksproxystate "Wi-Fi" off
