#!/usr/bin/env bash
# -v shows the jump connection:
ssh -v -J user@bastion target-user@internal 2>&1 | grep "channel"
# Look for: "direct-tcpip: listening port"
