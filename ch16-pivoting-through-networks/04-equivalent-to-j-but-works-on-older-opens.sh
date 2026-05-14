#!/usr/bin/env bash
# Equivalent to -J but works on older OpenSSH:
ssh -o ProxyCommand="ssh -W %h:%p user1@pivot1" user2@pivot2
