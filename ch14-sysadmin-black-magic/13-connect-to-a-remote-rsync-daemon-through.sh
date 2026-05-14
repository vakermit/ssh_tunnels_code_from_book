#!/usr/bin/env bash
# Connect to a remote rsync daemon through an SSH tunnel
# First: ssh -L 8730:localhost:873 server -N
# Then: rsync to the local tunnel port
rsync -avz rsync://localhost:8730/module/ /local/dest/

# Or simply use rsync's native SSH transport (most common):
rsync -avz -e "ssh -p 22" source/ user@server:/dest/
