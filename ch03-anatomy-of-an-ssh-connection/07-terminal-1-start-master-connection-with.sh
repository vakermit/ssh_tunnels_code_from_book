#!/usr/bin/env bash
# Terminal 1: Start master connection with debug output
ssh -vv -M -S /tmp/ssh_mux_%h user@server

# Terminal 2: Use the master (watch Terminal 1 for channel messages)
ssh -S /tmp/ssh_mux_%h user@server hostname

# Terminal 3: Another one
ssh -S /tmp/ssh_mux_%h user@server uptime
