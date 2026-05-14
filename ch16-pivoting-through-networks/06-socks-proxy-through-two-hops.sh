#!/usr/bin/env bash
# SOCKS proxy through two hops
ssh -J user1@pivot1 -D 1080 user2@pivot2
