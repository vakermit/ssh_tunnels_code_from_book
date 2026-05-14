#!/usr/bin/env bash
ssh -f -N -L 5432:db:5432 user@server
