#!/usr/bin/env bash
# Push your key temporarily and connect:
aws ec2-instance-connect send-ssh-public-key \
    --instance-id i-0abc123def456 \
    --instance-os-user ec2-user \
    --ssh-public-key file://~/.ssh/id_ed25519.pub

# Connect within 60 seconds:
ssh ec2-user@<instance-ip>

# Or combined in one command using the EC2 Instance Connect CLI:
mssh ec2-user@i-0abc123def456
