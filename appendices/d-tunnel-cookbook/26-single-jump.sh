#!/usr/bin/env bash
# Single jump:
ssh -J user@bastion target-user@internal-server

# Multi-hop chain:
ssh -J user@bastion1,user@bastion2 target-user@deep-server

# With different ports:
ssh -J user@bastion:2222 target-user@internal-server

# Background tunnel through jump host:
ssh -J user@bastion -L 8080:localhost:80 target-user@internal-server -N
