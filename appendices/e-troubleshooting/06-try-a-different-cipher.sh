#!/usr/bin/env bash
# Try a different cipher:
ssh -c aes256-gcm@openssh.com user@host
# If persistent, investigate network path for packet mangling
