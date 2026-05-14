#!/usr/bin/env bash
# SSH config for GCP with IAP:
Host gcp-*
    ProxyCommand gcloud compute start-iap-tunnel %h 22 --listen-on-stdin --zone=us-central1-a --project=my-project
    User your_email
