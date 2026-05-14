#!/usr/bin/env bash
# On the Azure VM, create a reverse tunnel to the AWS bastion:
ssh -R 15432:azure-db.postgres.database.azure.com:5432 \
    ec2-user@aws-bastion.company.com -N

# Now any instance in AWS can reach the Azure DB via aws-bastion:15432
