#!/usr/bin/env bash
# Time to wait before first connection attempt (seconds)
export AUTOSSH_GATETIME=30

# Time to wait between restart attempts (seconds)  
export AUTOSSH_POLL=600

# Path to the SSH binary
export AUTOSSH_PATH=/usr/bin/ssh

# Log file
export AUTOSSH_LOGFILE=/var/log/autossh.log

# Maximum lifetime before forced restart (useful for cert rotation)
export AUTOSSH_MAXLIFETIME=86400  # 24 hours
