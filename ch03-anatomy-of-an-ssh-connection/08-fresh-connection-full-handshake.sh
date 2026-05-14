#!/usr/bin/env bash
# Fresh connection (full handshake):
time ssh user@server exit

# Multiplexed connection (channel only):
ssh -M -S /tmp/test_mux -fN user@server  # Start master in background
time ssh -S /tmp/test_mux user@server exit
ssh -S /tmp/test_mux -O exit user@server  # Clean up master
