#!/usr/bin/env bash
ssh -L 5432:db:5432 user@bastion          # Listens on 127.0.0.1 only
ssh -L 0.0.0.0:5432:db:5432 user@bastion  # Listens on ALL interfaces
