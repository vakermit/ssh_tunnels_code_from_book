#!/usr/bin/env bash
ssh -o PreferredAuthentications=none user@your-server 2>&1 | grep "Authentications that can continue"
