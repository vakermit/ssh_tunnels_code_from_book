#!/usr/bin/env bash
ssh -L 5432:db-prod.internal:5432 bastion.corp.com
