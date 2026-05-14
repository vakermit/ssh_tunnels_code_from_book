#!/usr/bin/env bash
# From attacker, scan the internal network through the pivot
proxychains4 nmap -sT -Pn -p 22,80,443,3306,5432,8080 172.16.1.0/24
# Find: 172.16.1.50 has SSH(22), HTTP(8080) open
