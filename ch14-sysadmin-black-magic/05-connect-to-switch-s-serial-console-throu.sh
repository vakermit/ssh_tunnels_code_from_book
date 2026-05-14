#!/usr/bin/env bash
# Connect to switch's serial console through the console server
ssh admin@console-server.dc1.internal -p 2001
# Port 2001 = serial port 1 = that Cisco switch

# Or with a proper SSH config:
Host switch-dc1-console
    Hostname console-server.dc1.internal
    Port 2001
    User admin
    # This gives you a raw serial connection to the switch
    # Even if the switch's network stack is completely dead
