#!/usr/bin/env bash
# Single command to reach pivot2 through pivot1
ssh -J user1@pivot1 user2@pivot2

# Chain three hops? Just comma-separate:
ssh -J user1@pivot1,user2@pivot2 user3@target

# Combine with a local forward:
ssh -J user1@pivot1,user2@pivot2 -L 5432:10.10.30.100:5432 user3@pivot3
