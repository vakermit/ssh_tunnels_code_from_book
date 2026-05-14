#!/usr/bin/env bash
ssh -vvv user@server 2>&1 | grep "protocol version"
