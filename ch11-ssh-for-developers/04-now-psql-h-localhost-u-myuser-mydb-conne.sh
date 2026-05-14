#!/usr/bin/env bash
ssh -L 15432:db-server.internal:5432 bastion-host -N
