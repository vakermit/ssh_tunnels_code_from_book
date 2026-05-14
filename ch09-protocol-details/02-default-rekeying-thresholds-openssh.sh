#!/usr/bin/env bash
# Default rekeying thresholds (OpenSSH):
# - After 1-4 GB of data transferred (depends on cipher block size)
# - No time limit by default (RekeyLimit time is 0/none)

# Customize in ssh_config:
Host *
    RekeyLimit 512M 30m   # Rekey every 512MB or 30 minutes
