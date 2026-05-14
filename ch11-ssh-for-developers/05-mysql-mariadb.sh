#!/usr/bin/env bash
ssh -L 3306:mysql-host.internal:3306 bastion-host -N
