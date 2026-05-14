#!/usr/bin/env bash
# Nmap through the pivot (TCP connect scan only!)
proxychains4 nmap -sT -Pn -n 10.10.20.0/24 -p 22,80,443,445,3389

# Curl an internal web app
proxychains4 curl http://10.10.20.50/admin/

# Access an internal SMB share
proxychains4 smbclient //10.10.20.30/share -U admin

# Run Metasploit modules through the tunnel
proxychains4 msfconsole
