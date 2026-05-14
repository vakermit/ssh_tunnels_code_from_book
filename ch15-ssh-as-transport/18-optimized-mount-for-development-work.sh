#!/usr/bin/env bash
# Optimized mount for development work
sshfs user@server:/project ~/mnt/project \
    -o cache=yes \
    -o kernel_cache \
    -o compression=no \
    -o large_read \
    -o Ciphers=aes128-gcm@openssh.com \
    -o ServerAliveInterval=15 \
    -o reconnect \
    -o dir_cache=yes \
    -o dcache_timeout=60 \
    -o attr_timeout=60 \
    -o entry_timeout=60

# Breakdown:
# cache=yes          — enable caching
# kernel_cache       — use kernel page cache (big speed boost for reads)
# compression=no     — skip compression (wastes CPU on fast links)
# large_read         — bigger read requests (fewer round trips)
# Ciphers=aes128-gcm — fastest secure cipher
# reconnect          — auto-reconnect on network disruption
# dcache_timeout=60  — cache directory listings for 60 seconds
# attr_timeout=60    — cache file attributes for 60 seconds
