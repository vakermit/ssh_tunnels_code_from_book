#!/usr/bin/env bash
# Tunnel inside a tunnel inside a tunnel:
# Layer 1: SSH over DNS (because WiFi blocks everything)
sudo iodine -f t.example.com
ssh -L 2222:hop2.example.com:22 user@10.53.0.1

# Layer 2: SSH through layer 1 to reach a corporate bastion
ssh -p 2222 -L 3333:internal-bastion:22 user@localhost

# Layer 3: SSH through layers 1+2 to reach the actual target
ssh -p 3333 -L 5432:database:5432 user@localhost

# You are now tunneling PostgreSQL, inside SSH, inside SSH,
# inside SSH, inside DNS queries, over airport WiFi.
# Latency: Yes.
