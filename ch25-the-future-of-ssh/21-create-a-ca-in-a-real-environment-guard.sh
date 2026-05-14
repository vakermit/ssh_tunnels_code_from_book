#!/usr/bin/env bash
# Create a CA (in a real environment, guard this key carefully!)
mkdir -p ~/ssh-lab-ca && cd ~/ssh-lab-ca
ssh-keygen -t ed25519 -f ca_key -C "Lab SSH CA" -N ""

# Generate a user key
ssh-keygen -t ed25519 -f user_key -C "lab-user" -N ""

# Sign the user key (issue a certificate)
ssh-keygen -s ca_key \
    -I "lab-user-cert-001" \
    -n "labuser,root" \
    -V +1h \
    -z 1 \
    user_key.pub

# Examine the certificate
ssh-keygen -L -f user_key-cert.pub
# Note: Valid principals, expiry time, serial number

# Configure a test server to trust the CA:
# Copy ca_key.pub to the server, then in sshd_config:
#   TrustedUserCAKeys /etc/ssh/ca_key.pub
# Restart sshd

# Test: SSH using the certificate
ssh -i user_key -o CertificateFile=user_key-cert.pub labuser@server

# Test: Wait for the certificate to expire (1 hour), then try again
# It should FAIL — demonstrating automatic expiry

# Exercise: Write a script that re-signs the key every 55 minutes
# and restarts your tunnel — simulating what Vault/step-ca do automatically
