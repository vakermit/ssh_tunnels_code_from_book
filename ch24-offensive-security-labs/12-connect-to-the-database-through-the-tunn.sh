#!/usr/bin/env bash
# Connect to the database through the tunnel chain
psql -h localhost -p 3333 -U admin -d ctf_flags
# SELECT * FROM flags;
# FLAG{multi_hop_pivot_master_2024}
