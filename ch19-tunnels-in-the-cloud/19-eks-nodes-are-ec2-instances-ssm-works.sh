#!/usr/bin/env bash
# EKS nodes are EC2 instances — SSM works:
aws ssm start-session --target <node-instance-id>

# Or combine with kubectl for the best of both:
# 1. Get the node IP from kubectl
NODE_IP=$(kubectl get nodes -o jsonpath='{.items[0].status.addresses[?(@.type=="InternalIP")].address}')
# 2. SSM to the node, then access cluster network
aws ssm start-session --target $(aws ec2 describe-instances \
    --filters "Name=private-ip-address,Values=$NODE_IP" \
    --query 'Reservations[0].Instances[0].InstanceId' --output text)
