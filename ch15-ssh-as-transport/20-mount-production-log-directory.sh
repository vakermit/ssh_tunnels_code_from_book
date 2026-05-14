#!/usr/bin/env bash
# Mount production log directory
sshfs monitor@prod-server:/var/log/app ~/mnt/prod-logs -o ro

# Now use local tools for analysis
grep -c "ERROR" ~/mnt/prod-logs/app.log
tail -f ~/mnt/prod-logs/app.log  # Real-time log following!
cat ~/mnt/prod-logs/app.log | jq '.level=="error"' | wc -l
