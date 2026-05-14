#!/usr/bin/env bash
# Terminal 1:
sudo tcpdump -i any port 22 -w /tmp/ssh.pcap &
# Terminal 2:
ssh -L 5432:db:5432 server
# Terminal 3:
psql -h localhost -p 5432 -c "SELECT 1"
