#!/usr/bin/env bash
# waypipe (where available):
waypipe ssh user@remote-server -- firefox

# More practical: VNC over SSH tunnel
ssh -L 5900:localhost:5900 user@remote-server
# Then connect VNC viewer to localhost:5900
