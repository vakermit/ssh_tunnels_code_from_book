#!/usr/bin/env bash
# 1. Create a test dataset
mkdir -p /tmp/rsync-test/source
dd if=/dev/urandom of=/tmp/rsync-test/source/large-file bs=1M count=100

# 2. Time transfer WITHOUT compression
time rsync -av /tmp/rsync-test/source/ user@server:/tmp/rsync-test-dest/

# 3. Time transfer WITH compression (clear dest first: ssh server "rm -rf /tmp/rsync-test-dest")
time rsync -avz /tmp/rsync-test/source/ user@server:/tmp/rsync-test-dest/

# 4. Test with bandwidth limiting (~5 MB/s)
time rsync -avz --bwlimit=5000 /tmp/rsync-test/source/ user@server:/tmp/rsync-test-dest/

# 5. Test incremental — modify 1MB of the 100MB file
dd if=/dev/urandom of=/tmp/rsync-test/source/large-file bs=1M count=1 seek=50 conv=notrunc
time rsync -avz --stats /tmp/rsync-test/source/ user@server:/tmp/rsync-test-dest/
# Note: only ~1MB should transfer!
