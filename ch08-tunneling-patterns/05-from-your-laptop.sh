#!/usr/bin/env bash
ssh -p 2222 user@yourserver.com
# Or if the reverse tunnel binds on localhost only:
ssh yourserver.com   # first hop
ssh -p 2222 localhost  # through the reverse tunnel
