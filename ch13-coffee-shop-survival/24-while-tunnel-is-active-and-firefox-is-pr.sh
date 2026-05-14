#!/usr/bin/env bash
# While tunnel is active and Firefox is proxied:
# 1. Open Wireshark on your laptop
# 2. Filter: udp.port == 53
# 3. Browse several websites in Firefox
# 4. You should see ZERO DNS packets in Wireshark
#    (all DNS is being resolved at the server end)

# If you DO see DNS packets, socks_remote_dns is not working
