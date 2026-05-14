#!/usr/bin/env bash
ssh -N -L 5432:db-prod:5432 user@bastion
