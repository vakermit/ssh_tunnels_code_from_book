#!/usr/bin/env bash
# Remote: start with debugpy
python -m debugpy --listen 0.0.0.0:5678 --wait-for-client app.py

# Local: tunnel it
ssh -L 5678:localhost:5678 remote-server -N
