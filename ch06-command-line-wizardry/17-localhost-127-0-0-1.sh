#!/usr/bin/env bash
ssh -L 5432:db:5432 user@server        # Default: binds to 127.0.0.1
ssh -L 127.0.0.1:5432:db:5432 user@server  # Explicit: same thing
