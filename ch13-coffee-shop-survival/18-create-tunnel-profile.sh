#!/usr/bin/env bash
# Create tunnel profile
firefox -CreateProfile "TunnelMode"

# Set prefs programmatically
PROFILE_DIR=$(find ~/Library/Application\ Support/Firefox/Profiles -name "*.TunnelMode" -type d)
cat > "${PROFILE_DIR}/user.js" << 'EOF'
user_pref("network.proxy.type", 1);
user_pref("network.proxy.socks", "127.0.0.1");
user_pref("network.proxy.socks_port", 1080);
user_pref("network.proxy.socks_version", 5);
user_pref("network.proxy.socks_remote_dns", true);
user_pref("network.proxy.no_proxies_on", "localhost, 127.0.0.1");
user_pref("browser.dns.disablePrefetch", true);
user_pref("media.peerconnection.enabled", false);  // Disable WebRTC leaks
EOF
