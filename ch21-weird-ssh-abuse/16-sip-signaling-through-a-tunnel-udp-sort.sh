#!/usr/bin/env bash
# SIP signaling through a tunnel (UDP... sort of):
# SIP uses TCP or UDP. TCP variant works directly:
ssh -L 5060:pbx.internal:5060 bastion -N

# For UDP SIP, you need a UDP relay on both sides:
# Remote side: socat UDP4-LISTEN:5060,fork TCP:localhost:15060
# Tunnel: ssh -L 15060:localhost:15060 bastion -N  
# Local: socat TCP4-LISTEN:15060,fork UDP4:localhost:5060
# (Yes, this is ridiculous. That's why VoIP people hate firewalls.)
