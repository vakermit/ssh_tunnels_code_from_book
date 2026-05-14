#!/usr/bin/env bash
ssh -L 5432:db-server.internal.corp:5432 bastion.corp.com
