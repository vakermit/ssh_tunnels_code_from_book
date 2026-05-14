#!/usr/bin/env bash
# Use faster cipher for high-bandwidth links
rsync -avz -e "ssh -c aes128-gcm@openssh.com" source/ server:/dest/

# Disable compression in SSH if rsync is handling it
rsync -avz -e "ssh -o Compression=no" source/ server:/dest/

# Increase SSH buffer size for high-latency links
rsync -avz -e "ssh -o IPQoS=throughput" source/ server:/dest/
