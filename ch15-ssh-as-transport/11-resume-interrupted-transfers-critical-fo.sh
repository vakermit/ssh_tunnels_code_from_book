#!/usr/bin/env bash
# Resume interrupted transfers (critical for large files)
rsync -avz --partial --progress large-file.tar.gz server:/dest/

# --partial keeps partially-transferred files
# Re-running the command picks up where it left off

# Even better: --partial-dir stores partials separately
rsync -avz --partial-dir=.rsync-partial --progress \
    large-backup.tar.gz server:/backups/

# Partials go to .rsync-partial/ — clean separation from complete files
