#!/usr/bin/env bash
# Step 1: Establish a SOCKS proxy through pivot1
docker exec -it attacker bash
ssh -D 1080 -N -f pentest@172.16.10.100

# Step 2: Configure proxychains
cat > /etc/proxychains4.conf << 'EOF'
# proxychains configuration for Lab 3
strict_chain
proxy_dns
tcp_read_time_out 15000
tcp_connect_time_out 8000

[ProxyList]
socks5 127.0.0.1 1080
EOF

# Step 3: Scan the internal network through the proxy
# NOTE: Must use -sT (TCP connect) — SYN scans don't work through SOCKS
proxychains4 nmap -sT -Pn -p 22,80,443,5432,3306,8080 172.16.20.0/24

# Expected output (through proxychains):
# 172.16.20.200 - Port 22 open (pivot2)
# 172.16.20.x   - Various other hosts if you added them

# Step 4: Use proxychains with other tools
proxychains4 curl http://172.16.30.80/flag.html
proxychains4 psql -h 172.16.30.50 -U postgres -c "SELECT version();"

# Step 5: Chain through both pivots for deep network access
ssh -D 1081 -N -f -p 2222 pentest@localhost  # Assuming Lab 1's forward is up

# Update proxychains for double-hop:
cat > /etc/proxychains4.conf << 'EOF'
strict_chain
proxy_dns
tcp_read_time_out 15000
tcp_connect_time_out 8000

[ProxyList]
socks5 127.0.0.1 1080
socks5 127.0.0.1 1081
EOF

# Now scan the deep network
proxychains4 nmap -sT -Pn -p 5432,80 172.16.30.0/24
