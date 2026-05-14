#!/usr/bin/env bash
# What key exchange algorithms does your SSH client support?
ssh -Q kex

# What's the actual negotiated algorithm for a connection?
ssh -vvv user@host 2>&1 | grep "kex:"
# Look for: kex: algorithm: sntrup761x25519-sha512@openssh.com

# Force the post-quantum hybrid KEX:
ssh -o KexAlgorithms=sntrup761x25519-sha512@openssh.com user@host
