#!/usr/bin/env bash
# Parallel redirectors
ssh -R 0.0.0.0:4443:localhost:443 user@redirector1 &
ssh -R 0.0.0.0:4443:localhost:443 user@redirector2 &
ssh -R 0.0.0.0:4443:localhost:443 user@redirector3 &
