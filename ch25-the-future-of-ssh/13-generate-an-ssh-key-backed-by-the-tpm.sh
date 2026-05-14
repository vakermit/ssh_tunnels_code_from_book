#!/usr/bin/env bash
# Generate an SSH key backed by the TPM
# Using tpm2-pkcs11:
ssh-keygen -D /usr/lib/x86_64-linux-gnu/libtpm2_pkcs11.so

# Or using clevis + tpm2-tools for key wrapping:
# The private key is encrypted and can only be unwrapped by the TPM on THIS machine
tpm2_createprimary -C e -c primary.ctx
tpm2_create -C primary.ctx -G ecc -u key.pub -r key.priv -a "fixedtpm|fixedparent|sensitivedataorigin|userwithauth|sign"
tpm2_load -C primary.ctx -u key.pub -r key.priv -c key.ctx

# This means:
# - Copying the key file to another machine is useless (can't unwrap without THIS TPM)
# - Imaging the disk doesn't steal the key
# - Only this physical machine can authenticate
