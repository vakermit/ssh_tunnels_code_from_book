#!/usr/bin/env bash
ssh -i ~/.ssh/id_ed25519_work -o ServerAliveInterval=60 -o ServerAliveCountMax=3 deploy@bastion.example.com
