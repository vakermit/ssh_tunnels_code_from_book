#!/usr/bin/env bash
# Start a shared screen session over the serial port
ssh pi@console-pi "screen -S shared-serial /dev/ttyUSB0 9600"

# Second person joins:
ssh pi@console-pi "screen -x shared-serial"
# Both see the same serial output in real time
