#!/usr/bin/env bash
# Access the database through the containerized bastion:
ssh -p 2222 -L 5432:database:5432 tunnel@docker-host
psql -h localhost -p 5432 -U postgres
