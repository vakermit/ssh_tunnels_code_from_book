#!/usr/bin/env bash
# macOS pf rules (add to /etc/pf.conf)
# Block all DNS except through our tunnel
block drop quick on en0 proto { tcp, udp } from any to any port 53
