#!/bin/bash
# ~/scripts/auto-tunnel.sh
# Call this from a LaunchAgent or cron

TRUSTED_SSIDS=("HomeNetwork" "OfficeWiFi")
# Note: on macOS, en0 is typically Wi-Fi but verify with: networksetup -listallhardwareports
CURRENT_SSID=$(networksetup -getairportnetwork en0 | awk -F': ' '{print $2}')

# Check if current network is trusted
for ssid in "${TRUSTED_SSIDS[@]}"; do
    if [ "$CURRENT_SSID" = "$ssid" ]; then
        echo "[*] On trusted network: ${CURRENT_SSID}"
        tunnel-down 2>/dev/null
        exit 0
    fi
done

# Untrusted network — tunnel up
echo "[!] Untrusted network: ${CURRENT_SSID} — starting tunnel"
tunnel-up
