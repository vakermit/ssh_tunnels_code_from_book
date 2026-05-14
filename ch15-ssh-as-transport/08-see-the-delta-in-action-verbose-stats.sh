#!/usr/bin/env bash
# See the delta in action (verbose stats)
rsync -avz --stats source-file user@server:/dest/
# Output shows:
# Total bytes sent: 10,485,760  (the delta)
# Total file size: 1,073,741,824 (the full file)
# Speed-up: 102.40  (100x less data transferred!)
