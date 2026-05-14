#!/usr/bin/env bash
# Step 1: Forward local port 5432 through pivot1 to the database
ssh -L 5432:10.10.20.100:5432 user@pivot1
