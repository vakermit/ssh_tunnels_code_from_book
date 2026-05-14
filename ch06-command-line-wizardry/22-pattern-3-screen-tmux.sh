#!/usr/bin/env bash
tmux new-session -d -s tunnels "ssh -N -L 5432:db:5432 user@server"
