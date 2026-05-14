#!/usr/bin/env bash
# Remove stale socket:
rm ~/.ssh/sockets/user@host-22
# Or check master:
ssh -S ~/.ssh/sockets/user@host-22 -O check host
