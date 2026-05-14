#!/usr/bin/env bash
# Defenders can see tunnel arguments in the process list
ps aux | grep ssh
# Output:
# attacker  4521  ssh -D 1080 -N user@10.10.20.15
# attacker  4530  ssh -L 3306:10.10.30.100:3306 -N user@10.10.20.15
