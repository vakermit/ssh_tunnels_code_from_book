#!/usr/bin/env bash
# This only works from YOUR machine:
ssh -L 127.0.0.1:5432:db:5432 bastion

# This works from other machines on your network:
ssh -L 0.0.0.0:5432:db:5432 bastion
