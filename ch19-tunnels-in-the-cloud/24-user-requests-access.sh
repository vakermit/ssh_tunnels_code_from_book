#!/usr/bin/env bash
# User requests access:
# -> Approval workflow triggers
# -> CA signs a certificate valid for 4 hours, restricted to specific principals

ssh-keygen -s /path/to/ca_key \
    -I "alice-emergency-access-ticket-1234" \
    -n root,deploy \
    -V +4h \
    -O source-address=10.0.1.50 \
    -O force-command="/usr/local/bin/restricted-shell.sh" \
    alice_key.pub

# Alice now has 4 hours of access from one specific IP, with forced command
# After 4 hours, the cert is cryptographically expired — no cleanup needed
