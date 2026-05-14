#!/usr/bin/env bash
# This LOOKS like scp but actually uses SFTP under the hood (OpenSSH 9+):
scp file.txt server:/tmp/

# Force legacy SCP protocol (not recommended):
scp -O file.txt server:/tmp/

# What you should use instead:
sftp server:/tmp/ <<< "put file.txt"
# Or just use rsync
