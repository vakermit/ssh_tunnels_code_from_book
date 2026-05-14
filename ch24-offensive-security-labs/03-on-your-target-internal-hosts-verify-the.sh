#!/usr/bin/env bash
# On your target/internal hosts, verify they CANNOT reach the internet
ping -c 3 8.8.8.8
# Should: 100% packet loss or "Network unreachable"

# Verify the attacker CANNOT directly reach the target
# From attacker:
ping -c 3 10.10.20.50
# Should: "No route to host" or 100% loss

# Verify the pivot CAN reach both networks
# From pivot1:
ping -c 3 192.168.56.10   # Can reach attacker
ping -c 3 10.10.10.200    # Can reach pivot2 / internal

# Verify routing tables make sense
ip route show
# Should show distinct routes for each subnet, no default gateway to the internet
# on internal-only hosts
