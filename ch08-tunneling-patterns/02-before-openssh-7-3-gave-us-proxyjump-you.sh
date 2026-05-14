#!/usr/bin/env bash
ssh -o ProxyCommand="ssh -W %h:%p jump1.corp.com" -L 5432:db-prod:5432 jump2.secure.corp.com
