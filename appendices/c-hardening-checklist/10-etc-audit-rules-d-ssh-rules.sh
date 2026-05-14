#!/usr/bin/env bash
# /etc/audit/rules.d/ssh.rules
-w /etc/ssh/sshd_config -p wa -k sshd_config_change
-w /etc/ssh/ -p wa -k ssh_dir_change
-w /root/.ssh/ -p wa -k root_ssh_change
-a always,exit -F dir=/home -F name=authorized_keys -F perm=wa -k auth_keys_change
-a always,exit -F dir=/home -F name=.ssh -F perm=wa -k ssh_dir_change
