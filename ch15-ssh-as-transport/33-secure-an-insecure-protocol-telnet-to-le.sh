#!/usr/bin/env bash
# Secure an insecure protocol (telnet to legacy equipment)
ssh -L 2323:legacy-device:23 jumphost
telnet localhost 2323  # Encrypted!

# Wrap an SMTP server (testing email locally)
ssh -L 2525:mail-server:25 bastion
swaks --to test@domain.com --server localhost:2525

# Access a VNC server securely
ssh -L 5900:vnc-server:5900 bastion
open vnc://localhost:5900  # macOS Screen Sharing
