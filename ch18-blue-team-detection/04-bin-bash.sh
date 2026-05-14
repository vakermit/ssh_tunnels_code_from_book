#!/bin/bash
# /usr/local/bin/ssh-tunnel-alert.sh
# Monitor auth.log for reverse tunnel creation

tail -F /var/log/auth.log | grep --line-buffered "forwarded-tcpip" | while read line; do
    user=$(echo "$line" | grep -oP 'user \K\w+')
    echo "[ALERT] Reverse tunnel created by $user: $line" | \
        mail -s "SSH Reverse Tunnel Alert" soc@company.com
    
    # Or send to your SIEM
    logger -t ssh-tunnel-alert -p security.warning "$line"
done
