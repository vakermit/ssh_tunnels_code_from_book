#!/usr/bin/env bash
# Direct IAP tunnel (no bastion needed!)
gcloud compute ssh my-instance --zone=us-central1-a --tunnel-through-iap

# Port forward through IAP:
gcloud compute ssh my-instance --zone=us-central1-a --tunnel-through-iap \
    -- -L 5432:10.128.0.50:5432 -N

# Or start an IAP TCP tunnel directly:
gcloud compute start-iap-tunnel my-instance 5432 \
    --local-host-port=localhost:15432 \
    --zone=us-central1-a
