#!/usr/bin/env bash
ssh -L 5432:localhost:5432 bastion-host -N
