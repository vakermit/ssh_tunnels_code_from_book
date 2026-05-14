#!/usr/bin/env bash
ssh -L 13306:mysql-host.internal:3306 bastion-host -N
# mysql -h 127.0.0.1 -P 13306 -u myuser -p mydb
