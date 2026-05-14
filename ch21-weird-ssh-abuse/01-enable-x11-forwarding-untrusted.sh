#!/usr/bin/env bash
# Enable X11 forwarding (untrusted):
ssh -X user@remote-server
# Now run any GUI app — it renders on YOUR screen:
firefox &
wireshark &
xeyes &  # The classic test

# Enable X11 forwarding (trusted — less secure, more compatible):
ssh -Y user@remote-server
