#!/usr/bin/env bash
ssh -f -N -L 8080:internal-wiki:80 user@bastion
