#!/usr/bin/env bash
nohup ssh -N -L 5432:db:5432 user@server &
