#!/usr/bin/env bash
# Crontab entry on source server:
# Backup database nightly at 2 AM
0 2 * * * /usr/bin/ssh -i /home/backup/.ssh/backup_key -o BatchMode=yes -o StrictHostKeyChecking=accept-new backup@db-server "pg_dump production > /backups/nightly-\$(date +\%Y\%m\%d).sql" 2>> /var/log/backup-errors.log

# Key flags:
# -i = specific key (don't rely on agent)
# -o BatchMode=yes = fail immediately if key auth doesn't work (never prompt)
# -o StrictHostKeyChecking=accept-new = accept new hosts, reject changed ones
