#!/usr/bin/env bash
# Check if there's a rule blocking your traffic:
sudo iptables -L -n -v | grep -i drop
sudo iptables -L -n -v | grep -i reject

# Check specific chain:
sudo iptables -L INPUT -n -v
sudo iptables -L FORWARD -n -v  # Relevant for -w tun tunnels

# Watch live drops:
sudo iptables -I INPUT -j LOG --log-prefix "IPT_DROP: " --log-level 4
# Then: dmesg -w | grep IPT_DROP

# nftables (modern Linux):
sudo nft list ruleset
