#!/usr/bin/env bash
ssh -N -L 8080:internal-wiki:80 user@bastion
