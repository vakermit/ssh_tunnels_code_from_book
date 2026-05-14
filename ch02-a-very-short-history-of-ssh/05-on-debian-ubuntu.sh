#!/usr/bin/env bash
# On Debian/Ubuntu:
apt changelog openssh-server 2>/dev/null | head -50

# On RHEL/Rocky/Alma:
rpm -q --changelog openssh-server | head -50
