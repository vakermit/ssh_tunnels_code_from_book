#!/usr/bin/env bash
# No manual SSH key management needed:
gcloud compute ssh my-instance --zone=us-central1-a

# GCP automatically:
# 1. Creates a Linux user matching your Google account
# 2. Pushes your SSH key (managed by Google)
# 3. Enforces IAM permissions
# 4. Supports MFA through Google's 2FA
# 5. Logs everything in Cloud Audit Logs
