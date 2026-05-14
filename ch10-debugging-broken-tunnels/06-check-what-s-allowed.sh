#!/usr/bin/env bash
# Check what's allowed:
aws ec2 describe-security-groups --group-ids sg-12345678

# Common gotcha: the bastion's security group allows SSH in (port 22),
# but doesn't allow outbound to the destination on the needed port.
# Outbound is usually "allow all" but if it's restricted...
