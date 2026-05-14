#!/usr/bin/env bash
# Quick tunnel — one command to safety
tunnel-up() {
    echo "[*] Starting SSH tunnel..."
    ssh -D 1080 -N -f -o ServerAliveInterval=30 -o ServerAliveCountMax=3 tunnel-direct
    if [ $? -eq 0 ]; then
        echo "[+] Tunnel UP on localhost:1080"
        echo "[*] Testing..."
        EXT_IP=$(curl -s --socks5-hostname localhost:1080 ifconfig.me)
        echo "[+] External IP through tunnel: ${EXT_IP}"
        # Enable system SOCKS on macOS
        networksetup -setsocksfirewallproxy "Wi-Fi" 127.0.0.1 1080
        networksetup -setsocksfirewallproxystate "Wi-Fi" on
        echo "[+] System SOCKS proxy enabled"
    else
        echo "[-] Tunnel FAILED — trying proxy method..."
        ssh -N -f -o ServerAliveInterval=30 tunnel-proxy
    fi
}

tunnel-down() {
    echo "[*] Killing tunnel..."
    pkill -f "ssh.*-D 1080"
    networksetup -setsocksfirewallproxystate "Wi-Fi" off
    echo "[+] Tunnel DOWN, system proxy disabled"
}

tunnel-status() {
    if pgrep -f "ssh.*-D 1080" > /dev/null; then
        EXT_IP=$(curl -s --socks5-hostname localhost:1080 --max-time 5 ifconfig.me)
        echo "[+] Tunnel ACTIVE — exit IP: ${EXT_IP}"
    else
        echo "[-] No tunnel running"
    fi
}

# DNS leak check
dns-check() {
    echo "[*] Checking DNS resolution path..."
    echo "Direct DNS:"
    dig +short whoami.akamai.net
    echo "Through tunnel:"
    curl -s --socks5-hostname localhost:1080 "https://1.1.1.1/cdn-cgi/trace" | grep ip
}
