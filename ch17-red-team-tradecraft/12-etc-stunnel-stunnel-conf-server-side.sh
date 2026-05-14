#!/usr/bin/env bash
# /etc/stunnel/stunnel.conf (server side)
[ssh-over-tls]
accept = 443
connect = 127.0.0.1:22
cert = /etc/stunnel/cert.pem
key = /etc/stunnel/key.pem
