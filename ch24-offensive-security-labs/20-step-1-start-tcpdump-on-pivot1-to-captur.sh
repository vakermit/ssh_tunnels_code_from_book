#!/usr/bin/env bash
# Step 1: Start tcpdump on pivot1 to capture the SSH traffic
docker exec pivot1 bash -c "tcpdump -i any -w /tmp/tunnel_traffic.pcap port 22 &"

# Step 2: Establish a tunnel with real data flowing through it
docker exec -it attacker bash
ssh -L 5432:172.16.30.50:5432 -N -f pentest@172.16.10.100

# Step 3: Generate traffic through the tunnel
psql -h localhost -p 5432 -U postgres -c "SELECT generate_series(1,10000);" > /dev/null

# Step 4: Analyze the capture
docker exec pivot1 bash -c "kill %1"  # Stop tcpdump
docker cp pivot1:/tmp/tunnel_traffic.pcap ./tunnel_traffic.pcap

# Examine with tcpdump
tcpdump -r tunnel_traffic.pcap -n | head -50

# Look for tunnel indicators:
# - Long-lived SSH connections (duration)
# - Unusual data volume for SSH (interactive SSH is bursty; tunnel traffic is sustained)
# - Packet sizes (tunnel traffic often has consistent packet sizes)

tcpdump -r tunnel_traffic.pcap -n 'tcp port 22' | \
    awk '{print $1}' | cut -d. -f1-3 | sort | uniq -c | sort -rn
# Shows timing patterns — sustained traffic = likely tunnel

# Step 5: Zeek analysis (if available)
docker exec pivot1 bash -c "apt install -y zeek && zeek -r /tmp/tunnel_traffic.pcap"
docker exec pivot1 bash -c "cat conn.log | zeek-cut id.orig_h id.orig_p id.resp_h id.resp_p duration orig_bytes resp_bytes"

# What to look for in Zeek logs:
# - SSH connections with high byte counts (tunneled data)
# - SSH connections with long durations (persistent tunnels)
# - SSH connections where orig_bytes ≈ resp_bytes (interactive is asymmetric; tunnels are more symmetric)

# Step 6: Write a simple detection rule
cat > detect_tunnel.sh << 'DETECT'
#!/bin/bash
# Simple SSH tunnel detection heuristic
# Flag SSH connections with > 1MB transferred or > 1 hour duration

zeek-cut id.orig_h id.resp_h duration orig_bytes resp_bytes service < conn.log | \
awk '$6 == "ssh" && ($4 > 1000000 || $5 > 1000000 || $3 > 3600) {
    printf "ALERT: Possible SSH tunnel: %s → %s | Duration: %.0fs | Bytes: %s/%s\n",
        $1, $2, $3, $4, $5
}'
DETECT
chmod +x detect_tunnel.sh
