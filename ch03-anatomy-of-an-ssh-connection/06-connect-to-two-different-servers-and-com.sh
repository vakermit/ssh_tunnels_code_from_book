#!/usr/bin/env bash
ssh -vv server1 2>&1 | grep "kex:" > /tmp/server1_kex.txt
ssh -vv server2 2>&1 | grep "kex:" > /tmp/server2_kex.txt
diff /tmp/server1_kex.txt /tmp/server2_kex.txt
