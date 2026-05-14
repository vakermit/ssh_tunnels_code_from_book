#!/usr/bin/env bash
# Start every engagement with a logging wrapper
script -t 2>~/engagement/timing.log ~/engagement/session.log

# Or use tmux with logging
tmux new-session -s engagement \; \
  pipe-pane -o "cat >> ~/engagement/tmux-$(date +%Y%m%d-%H%M%S).log"
