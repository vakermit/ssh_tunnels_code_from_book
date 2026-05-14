#!/usr/bin/env bash
# VirtualBox - Create an internal network (no internet access)
VBoxManage modifyvm "pivot1" --nic2 intnet --intnet2 "lab-internal"
VBoxManage modifyvm "pivot2" --nic2 intnet --intnet2 "lab-internal"
VBoxManage modifyvm "target-db" --nic1 intnet --intnet1 "lab-internal"

# The target-db VM has NO external connectivity — only reachable through pivots
