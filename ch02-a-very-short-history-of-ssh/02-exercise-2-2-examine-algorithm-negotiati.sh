#!/usr/bin/env bash
ssh -vv user@server 2>&1 | grep "kex:"
