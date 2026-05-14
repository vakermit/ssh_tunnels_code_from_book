#!/usr/bin/env bash
# See if the SSH server is connecting to the destination:
sudo tcpdump -i any host db.internal and port 5432 -n
