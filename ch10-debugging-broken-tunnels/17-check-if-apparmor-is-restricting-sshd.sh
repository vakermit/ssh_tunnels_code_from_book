#!/usr/bin/env bash
# Check if AppArmor is restricting sshd:
sudo aa-status | grep sshd

# Check for denials:
sudo dmesg | grep -i apparmor | grep -i denied

# Put sshd profile in complain mode (logs but doesn't block):
sudo aa-complain /usr/sbin/sshd
