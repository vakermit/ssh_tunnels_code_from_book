#!/usr/bin/env bash
# SSH into the always-on Pi, send WOL to the big server
ssh pi@raspberry-tunnel "wakeonlan AA:BB:CC:DD:EE:FF"

# Or using etherwake
ssh pi@raspberry-tunnel "sudo etherwake -i eth0 AA:BB:CC:DD:EE:FF"
