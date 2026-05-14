#!/usr/bin/env bash
# Check file arrived:
ssh -J user@bastion target-user@internal 'ls -la /tmp/localfile.tar.gz'

# Compare checksums:
LOCAL_SUM=$(sha256sum localfile.tar.gz | cut -d' ' -f1)
REMOTE_SUM=$(ssh -J user@bastion target-user@internal \
    'sha256sum /tmp/localfile.tar.gz' | cut -d' ' -f1)
[ "$LOCAL_SUM" = "$REMOTE_SUM" ] && echo "Match" || echo "MISMATCH"
