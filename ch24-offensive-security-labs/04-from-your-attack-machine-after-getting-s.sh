#!/usr/bin/env bash
# From your attack machine, after getting SSH creds/keys for Box A:
ssh -L 9200:box-b-ip:9200 user@box-a
# Now localhost:9200 → Box B:9200 through Box A
