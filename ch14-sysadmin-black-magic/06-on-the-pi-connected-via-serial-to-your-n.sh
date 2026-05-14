#!/usr/bin/env bash
# On the Pi (connected via serial to your network gear):
# Install ser2net
apt install ser2net

# /etc/ser2net.yaml
connection: &cisco-switch
    accepter: tcp,2001
    enable: on
    connector: serialdev,/dev/ttyUSB0,9600n81,local
    options:
      kickolduser: true
