#!/usr/bin/env bash
# Anyone nearby can do this on open Wi-Fi
tcpdump -i wlan0 -w capture.pcap
# Then analyze at leisure with Wireshark
