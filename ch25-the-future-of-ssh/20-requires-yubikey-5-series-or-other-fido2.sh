#!/usr/bin/env bash
# Requires: YubiKey 5 series (or other FIDO2 device) plugged in

# Generate ed25519-sk key
ssh-keygen -t ed25519-sk -f ~/.ssh/id_ed25519_sk_lab -C "lab-fido2-key"
# Touch your YubiKey when it blinks

# Add the public key to a test server
ssh-copy-id -i ~/.ssh/id_ed25519_sk_lab.pub user@lab-server

# Test: SSH with hardware key (requires touch for each connection)
ssh -i ~/.ssh/id_ed25519_sk_lab user@lab-server
# Touch YubiKey → authenticated

# Test: Try to establish a persistent tunnel
ssh -i ~/.ssh/id_ed25519_sk_lab -L 8080:internal:80 -N user@lab-server
# Touch required — tunnel stays up until disconnected
# NOTE: No touch required to KEEP the tunnel alive, only to ESTABLISH it

# Advanced: Generate a resident key
ssh-keygen -t ed25519-sk -O resident -O application=ssh:lab \
    -f ~/.ssh/id_ed25519_sk_resident

# On a different machine, recover the resident key:
ssh-keygen -K  # Downloads all resident creds from the YubiKey
