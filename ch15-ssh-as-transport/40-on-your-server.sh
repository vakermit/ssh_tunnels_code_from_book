#!/usr/bin/env bash
# ON YOUR SERVER:
# 1. Install knockd
sudo apt install knockd

# 2. Configure (use the config from the port-knocking section above)
# 3. Set iptables to drop port 22
sudo iptables -A INPUT -p tcp --dport 22 -m state --state NEW -j DROP
# (Make sure ESTABLISHED connections still work so you don't lock yourself out!)

# ON YOUR LAPTOP:
# 4. Try SSH (should fail/timeout)
ssh -o ConnectTimeout=5 user@server "echo hi"  # Times out

# 5. Knock then connect
knock server 7000 8000 9000 && sleep 1 && ssh user@server "echo success"

# 6. IMPORTANT: Remove the iptables rule when done testing
ssh user@server "sudo iptables -D INPUT -p tcp --dport 22 -m state --state NEW -j DROP"
