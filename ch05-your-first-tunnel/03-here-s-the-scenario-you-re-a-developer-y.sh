#!/usr/bin/env bash
ssh -L 5432:db-prod.internal.corp:5432 deploy@bastion.yourcompany.com
