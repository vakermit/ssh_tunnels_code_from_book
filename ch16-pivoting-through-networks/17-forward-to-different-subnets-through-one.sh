#!/usr/bin/env bash
# Forward to different subnets through one pivot
ssh -L 3306:10.10.20.100:3306 \    # MySQL on server VLAN
    -L 5900:10.10.30.50:5900  \    # VNC on workstation VLAN
    -L 8080:10.10.40.10:8080  \    # Web app on app VLAN
    -D 1080                    \    # SOCKS for everything else
    user@pivot1
