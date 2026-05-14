#!/usr/bin/env bash
# Check mount
df -h ~/mnt/remote-project
ls ~/mnt/remote-project/

# Test write
touch ~/mnt/remote-project/test_file && rm ~/mnt/remote-project/test_file
