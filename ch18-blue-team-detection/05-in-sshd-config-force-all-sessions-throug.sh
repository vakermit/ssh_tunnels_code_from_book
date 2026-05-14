#!/usr/bin/env bash
# In sshd_config, force all sessions through a recording wrapper:
ForceCommand /usr/local/bin/session-recorder.sh

# session-recorder.sh
#!/bin/bash
LOGDIR="/var/log/ssh-sessions"
LOGFILE="$LOGDIR/${USER}_$(date +%Y%m%d_%H%M%S)_$$.log"
TIMEFILE="$LOGDIR/${USER}_$(date +%Y%m%d_%H%M%S)_$$.timing"

mkdir -p "$LOGDIR"
echo "Session recorded: $SSH_CLIENT -> $USER @ $(date)" >> "$LOGFILE"

# If original command was a tunnel, log that specifically
if [ -z "$SSH_ORIGINAL_COMMAND" ]; then
    script -q --timing="$TIMEFILE" "$LOGFILE"
else
    echo "Command: $SSH_ORIGINAL_COMMAND" >> "$LOGFILE"
    eval "$SSH_ORIGINAL_COMMAND"
fi
