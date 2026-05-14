#!/usr/bin/env bash
ssh -L 0.0.0.0:5432:db:5432 user@server
ssh -L \*:5432:db:5432 user@server       # Same thing
