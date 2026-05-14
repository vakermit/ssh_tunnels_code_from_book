#!/usr/bin/env bash
ssh -vvv user@server 2>&1 | tee /tmp/ssh_connection.log
