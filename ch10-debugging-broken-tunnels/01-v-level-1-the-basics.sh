#!/usr/bin/env bash
ssh -v -L 5432:db.internal:5432 bastion.corp.com
