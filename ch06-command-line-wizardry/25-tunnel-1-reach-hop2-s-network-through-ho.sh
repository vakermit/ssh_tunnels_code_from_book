#!/usr/bin/env bash
# Tunnel 1: Reach hop2's network through hop1
ssh -L 2222:hop2.internal:22 -L 3333:hop2.internal:3306 user@hop1

# This gives you a port forward to hop2's SSH, and MySQL on hop2
# But what if MySQL is on a THIRD host only reachable from hop2?

# Tunnel 2: Through tunnel 1, reach the third network
ssh -p 2222 -L 3306:mysql.deep-internal:3306 user@localhost
