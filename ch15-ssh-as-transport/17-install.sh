#!/usr/bin/env bash
# Install
brew install macfuse sshfs    # macOS (requires macFUSE)
apt install sshfs             # Linux

# Mount a remote directory
sshfs user@server:/var/www/app ~/mnt/remote-app

# Now you can use local tools on remote files
cd ~/mnt/remote-app
code .  # Open in VS Code — edits happen on the remote server!
grep -r "TODO" .
find . -name "*.log" -mtime -1
