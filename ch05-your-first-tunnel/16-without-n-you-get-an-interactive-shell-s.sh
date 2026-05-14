#!/usr/bin/env bash
ssh -f -N -L 5432:db-prod:5432 user@bastion
