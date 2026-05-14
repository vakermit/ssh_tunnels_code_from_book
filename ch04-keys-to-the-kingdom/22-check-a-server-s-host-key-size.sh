#!/usr/bin/env bash
# Check a server's host key size:
ssh-keyscan server.example.com 2>/dev/null | ssh-keygen -l -f -
# If you see "1024" anywhere, that server needs attention NOW.
