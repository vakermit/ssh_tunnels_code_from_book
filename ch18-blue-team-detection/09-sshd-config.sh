#!/usr/bin/env bash
# sshd_config
GatewayPorts no           # Default - remote forwards only on localhost
GatewayPorts yes          # Remote forwards accessible from any interface
GatewayPorts clientspecified  # Client chooses bind address
