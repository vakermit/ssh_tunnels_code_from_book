#!/usr/bin/env bash
# Instead of: ssh -A bastion, then ssh internal-server
# Do this:
ssh -J bastion user@internal-server
