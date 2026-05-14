#!/usr/bin/env bash
# -z enables compression during transfer
rsync -avz source/ server:/dest/

# But -z is WASTEFUL for already-compressed files:
# .jpg, .png, .mp4, .gz, .zip, .bz2 — these don't compress further
# Using -z on them wastes CPU for zero benefit

# Smart approach: skip compression for compressed files
rsync -av --compress --skip-compress=gz/jpg/mp4/zip/rar/bz2/xz/7z \
    source/ server:/dest/

# For high-bandwidth, low-latency links:
# Skip compression entirely — CPU overhead exceeds benefit
rsync -av source/ server:/dest/  # No -z

# For low-bandwidth links (satellite, cellular):
# Maximum compression is worth the CPU cost
rsync -avz --compress-level=9 source/ server:/dest/
