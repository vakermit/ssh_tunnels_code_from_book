#!/usr/bin/env bash
# Check if SELinux is blocking:
sudo ausearch -m avc -ts recent | grep ssh
sudo sealert -a /var/log/audit/audit.log

# Common: sshd can't bind to non-standard ports for forwarding
# Check sshd's allowed port types:
sudo semanage port -l | grep ssh

# Allow sshd to use a port:
sudo semanage port -a -t ssh_port_t -p tcp 8443

# Nuclear option (temporary, for testing only):
sudo setenforce 0
