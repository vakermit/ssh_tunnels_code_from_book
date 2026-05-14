#!/usr/bin/env bash
# One command to create a SOCKS proxy exiting from Pivot2's network
ssh -J user1@pivot1 -D 1080 user2@pivot2
