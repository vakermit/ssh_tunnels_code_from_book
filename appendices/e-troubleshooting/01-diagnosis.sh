#!/usr/bin/env bash
# Diagnosis:
ssh -vv user@host 2>&1 | grep -E "Offering|Trying|Next|userauth"
# Fix: Ensure correct key is offered
ssh -o IdentitiesOnly=yes -i ~/.ssh/correct_key user@host
