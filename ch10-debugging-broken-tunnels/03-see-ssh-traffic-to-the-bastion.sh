#!/usr/bin/env bash
# See SSH traffic to the bastion:
sudo tcpdump -i any port 22 -n

# See if traffic is reaching your local tunnel port:
sudo tcpdump -i lo port 5432 -n

# Full capture for Wireshark analysis:
sudo tcpdump -i any port 22 -w /tmp/ssh_capture.pcap
