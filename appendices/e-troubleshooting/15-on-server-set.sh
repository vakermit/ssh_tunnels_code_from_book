#!/usr/bin/env bash
# On server, set:
# GatewayPorts yes          (allow all)
# GatewayPorts clientspecified  (allow if client specifies 0.0.0.0)
sudo sshd -T | grep gatewayports
