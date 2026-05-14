#!/usr/bin/env bash
ssh -vvv -L 5432:db.internal:5432 bastion.corp.com 2>&1 | tee /tmp/ssh_debug.log
