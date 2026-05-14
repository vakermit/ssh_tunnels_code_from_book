#!/usr/bin/env bash
# On your attack machine, SSH to pivot1 and set up a local forward to pivot2's SSH port
ssh -L 2222:10.10.20.15:22 user@10.10.10.5

# In a new terminal, SSH to pivot2 through the forwarded port, and forward the target
ssh -L 5432:10.10.30.100:5432 -p 2222 user@localhost
