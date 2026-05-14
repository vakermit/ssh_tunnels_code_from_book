#!/usr/bin/env bash
# Check remotely (from another machine that can reach it):
nc -zv host 22
# On the server itself:
systemctl status sshd
ss -tlnp | grep 22
