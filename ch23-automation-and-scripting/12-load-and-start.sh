#!/usr/bin/env bash
# Load and start
launchctl load ~/Library/LaunchAgents/com.user.ssh-tunnel-prod-db.plist
launchctl start com.user.ssh-tunnel-prod-db
