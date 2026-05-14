#!/usr/bin/env bash
# /etc/nftables.conf (excerpt)
table inet filter {
    chain input {
        type filter hook input priority 0; policy drop;

        # Allow established connections
        ct state established,related accept

        # Rate limit new SSH connections: 3 per minute per IP
        tcp dport 22 ct state new limit rate 3/minute accept
        tcp dport 22 ct state new counter drop

        # Or use a meter for per-IP tracking
        tcp dport 22 ct state new \
            meter ssh-limit { ip saddr \
            limit rate 3/minute burst 5 packets } accept
        tcp dport 22 ct state new counter drop
    }
}
