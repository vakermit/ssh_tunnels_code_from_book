#!/usr/bin/env bash
# Your ~/.ssh/config might be setting something that breaks things:
ssh -F /dev/null -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null \
    -L 5432:db:5432 user@host
