#!/usr/bin/env bash
# Enable SOCKS proxy on Wi-Fi interface
networksetup -setsocksfirewallproxy "Wi-Fi" 127.0.0.1 1080

# Turn it on
networksetup -setsocksfirewallproxystate "Wi-Fi" on

# When done, turn it off
networksetup -setsocksfirewallproxystate "Wi-Fi" off
