#!/usr/bin/env bash
# The same YubiKey, different protocols:
# Web: Browser uses WebAuthn → FIDO2 → YubiKey
# SSH: OpenSSH uses sk-ssh-ed25519 → FIDO2 → YubiKey
# VPN: WireGuard uses... well, not yet. But soon.

# The unifying layer: FIDO2/CTAP2 protocol to the hardware device
# The differentiating layer: the application protocol on top (SSH, HTTPS, etc.)
