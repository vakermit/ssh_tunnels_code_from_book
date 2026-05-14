#!/usr/bin/env bash
# GKE nodes are behind IAP:
gcloud compute ssh <node-name> --tunnel-through-iap --zone=us-central1-a \
    -- -L 8080:10.100.0.50:80 -N
