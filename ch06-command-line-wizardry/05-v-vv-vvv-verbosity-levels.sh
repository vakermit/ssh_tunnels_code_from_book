#!/usr/bin/env bash
ssh -v  user@server   # Debug level 1 — key exchange, auth attempts
ssh -vv user@server   # Debug level 2 — above + packet-level details
ssh -vvv user@server  # Debug level 3 — everything, including raw content
