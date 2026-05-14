#!/usr/bin/env bash
# On your C2 server, set up a remote forward so the compromised host
# can reach your listener through the SSH tunnel
ssh -R 0.0.0.0:4443:localhost:443 user@redirector

# Now callbacks hitting redirector:4443 tunnel back to your C2 on localhost:443
