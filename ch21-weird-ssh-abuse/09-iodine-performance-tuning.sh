#!/usr/bin/env bash
# iodine performance tuning:
sudo iodine -f \
    -P password \
    -T CNAME \
    -O base128 \
    -L 0 \
    -I 1 \
    t.example.com

# Flag explanation:
# -T CNAME   — Record type to use (try NULL, TXT, CNAME, MX)
# -O base128 — Encoding (base32, base64, base128 — less compatible but faster)
# -L 0       — Lazy mode disabled (more queries but faster)
# -I 1       — Minimum interval between queries (seconds)

# Test which record types work:
iodine -f -T NULL t.example.com     # Best bandwidth if allowed
iodine -f -T TXT t.example.com      # Most commonly allowed
iodine -f -T CNAME t.example.com    # Works through most resolvers
