#!/usr/bin/env bash
# Forward the K8s API server through your bastion
ssh -L 6443:k8s-api.internal:6443 bastion-host -N
