#!/usr/bin/env bash
# Ansible's SSH invocation (simplified):
ssh -o ControlMaster=auto \
    -o ControlPersist=60s \
    -o ControlPath=/tmp/ansible-ssh-%h-%p-%r \
    user@server \
    "python3 /tmp/ansible-tmp-xxxx/module.py"

# Key optimizations in ansible.cfg:
[ssh_connection]
pipelining = True           # Reduces SSH round-trips dramatically
control_path_dir = /tmp/ansible-cp
ssh_args = -o ControlMaster=auto -o ControlPersist=60s

# For large fleets:
[defaults]
forks = 50                  # 50 parallel SSH connections
timeout = 30
