#!/usr/bin/env bash
# ~/.ssh/config
Host i-* mi-*
    ProxyCommand sh -c "aws ssm start-session --target %h --document-name AWS-StartSSHSession --parameters 'portNumber=%p'"
    User ec2-user
    IdentityFile ~/.ssh/my-key.pem

# Now you can SSH normally — SSM is just the transport:
ssh i-0abc123def456

# And all normal tunnel flags work:
ssh -L 5432:rds-instance.cluster-xyz.us-east-1.rds.amazonaws.com:5432 i-0abc123def456
ssh -D 1080 i-0abc123def456
