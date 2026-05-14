#!/usr/bin/env bash
# If you trust the change:
ssh-keygen -R hostname
ssh-keygen -R ip_address
# Then reconnect and verify the new fingerprint
