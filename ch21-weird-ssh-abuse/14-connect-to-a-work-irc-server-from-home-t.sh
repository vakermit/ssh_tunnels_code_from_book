#!/usr/bin/env bash
# Connect to a work IRC server from home through your jump host:
ssh -L 6667:irc.internal.company.com:6667 bastion
# Point your IRC client at localhost:6667

# Bonus: IRC over SSL through a tunnel:
ssh -L 6697:irc.internal.company.com:6697 bastion
