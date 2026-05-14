#!/usr/bin/env bash
# In authorized_keys, restrict what the key can do
command="/bin/false",no-agent-forwarding,no-X11-forwarding,permitopen="none" ssh-ed25519 AAAA... tunnel-key
