#!/usr/bin/env bash
# See what's in your agent:
ssh-add -l

# Fix: specify the correct key explicitly
ssh -o IdentitiesOnly=yes -i ~/.ssh/correct_key user@host
