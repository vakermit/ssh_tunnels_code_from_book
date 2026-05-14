#!/usr/bin/env bash
# Use a PIV key from a YubiKey:
ssh -I /usr/lib/opensc-pkcs11.so user@server

# Or configure in ~/.ssh/config:
Host enterprise-servers
    PKCS11Provider /usr/lib/opensc-pkcs11.so
