#!/usr/bin/env bash
ssh -L 5432:localhost:5432 bastion.corp.com
# This reaches port 5432 on bastion.corp.com, NOT on your machine
