#!/usr/bin/env bash
# On the outer connection's path:
sudo tc qdisc add dev eth0 root netem loss 2%
