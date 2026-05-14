#!/usr/bin/env bash
# Test DNS query through tunnel
dig @127.0.0.1 -p 1053 example.com +short
