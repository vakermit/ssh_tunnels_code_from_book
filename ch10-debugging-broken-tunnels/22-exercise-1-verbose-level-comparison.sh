#!/usr/bin/env bash
ssh -v user@server "echo hello" 2> /tmp/v1.log
ssh -vv user@server "echo hello" 2> /tmp/v2.log
ssh -vvv user@server "echo hello" 2> /tmp/v3.log
