#!/usr/bin/env bash
ssh -J jump1.corp.com,jump2.secure.corp.com -L 5432:db-prod:5432 final-target.secure.corp.com
