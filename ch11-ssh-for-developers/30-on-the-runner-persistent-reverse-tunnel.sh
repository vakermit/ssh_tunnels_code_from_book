#!/usr/bin/env bash
# On the runner (persistent reverse tunnel)
autossh -M 0 -N -R 2222:localhost:22 relay-server

# In your GitHub Action, SSH to the relay, then jump to the runner
ssh -J relay-server -p 2222 localhost "run-tests.sh"
