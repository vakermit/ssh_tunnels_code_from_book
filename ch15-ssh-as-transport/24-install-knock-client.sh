#!/usr/bin/env bash
# Install knock client
apt install knockd     # Linux (includes the 'knock' client)
brew install knock     # macOS

# Knock, then connect
knock server-ip 7000 8000 9000 && ssh user@server-ip

# Or as an SSH config ProxyCommand (automatic knocking):
Host protected-server
    Hostname server-ip
    User admin
    ProxyCommand bash -c 'knock %h 7000 8000 9000; sleep 1; exec nc %h %p'
