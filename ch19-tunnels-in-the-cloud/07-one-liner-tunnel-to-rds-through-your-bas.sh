#!/usr/bin/env bash
# One-liner: tunnel to RDS through your bastion
ssh -N -L 15432:my-cluster.cluster-ro-abc123.us-east-1.rds.amazonaws.com:5432 bastion-prod

# Now in another terminal:
psql -h localhost -p 15432 -U myuser -d production_db

# Or with SSM (no bastion needed, if you have an instance in the VPC):
aws ssm start-session \
    --target i-0abc123def456 \
    --document-name AWS-StartPortForwardingSessionToRemoteHost \
    --parameters '{"host":["my-cluster.cluster-abc123.us-east-1.rds.amazonaws.com"],"portNumber":["5432"],"localPortNumber":["15432"]}'
