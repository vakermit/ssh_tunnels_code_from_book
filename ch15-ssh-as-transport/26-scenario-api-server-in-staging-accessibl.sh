#!/usr/bin/env bash
# Scenario: API server in staging, accessible only from within the VPC
# You need to call it from your laptop during development

# Forward the staging API to localhost
ssh -L 3001:api.internal.staging:443 bastion-staging

# Now in your frontend code:
# const API_URL = "https://localhost:3001"  // hits staging API
