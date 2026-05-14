#!/usr/bin/env bash
# Basic Session Manager access:
aws ssm start-session --target i-0abc123def456

# Port forwarding through SSM (this is the tunnel equivalent):
aws ssm start-session \
    --target i-0abc123def456 \
    --document-name AWS-StartPortForwardingSession \
    --parameters '{"portNumber":["5432"],"localPortNumber":["15432"]}'
