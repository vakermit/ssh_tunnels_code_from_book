#!/usr/bin/env bash
# Check server config:
sshd -T | grep -E "allowtcpforwarding|permittunnel|x11forwarding|forcecommand"
# Check if a Match block restricts your user
sshd -T -C user=youruser,host=yourip | grep -i allow
