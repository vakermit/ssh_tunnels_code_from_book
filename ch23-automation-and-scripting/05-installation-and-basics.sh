#!/usr/bin/env bash
pip install paramiko
# Paramiko includes Ed25519 and SFTP support by default since v2.2+
# For GSSAPI (Kerberos) support:
pip install "paramiko[gssapi]"
