#!/usr/bin/env bash
ssh -t pi@raspberry-pi.local "picocom /dev/ttyUSB0 -b 9600"
# Full serial console access to the switch, over SSH
