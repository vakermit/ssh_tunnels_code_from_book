#!/usr/bin/env bash
# VNC (port 5900 + display number):
ssh -L 5900:target-machine:5900 bastion -N
# Connect VNC viewer to localhost:5900

# RDP (port 3389):
ssh -L 3389:windows-box.internal:3389 bastion -N
# Point your RDP client at localhost:3389

# Multiple RDP sessions to different machines:
ssh -L 3390:win-server-1:3389 -L 3391:win-server-2:3389 -L 3392:win-server-3:3389 bastion -N
