#!/usr/bin/env bash
# Machine A can reach Machine B but not Machine C
# Machine B can reach Machine C but not Machine A
# Solution: Bridge through B

# On Machine B:
ssh -R 10022:localhost:22 user@machineA  # Reverse tunnel to A
ssh -L 0.0.0.0:20022:machineC:22 user@machineC -N  # Forward to C

# On Machine A:
ssh -p 10022 -L 30022:localhost:20022 user@localhost  # Chain them
ssh -p 30022 user@localhost  # You're now on Machine C!
