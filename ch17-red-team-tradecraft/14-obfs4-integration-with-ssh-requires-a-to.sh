#!/usr/bin/env bash
# obfs4 integration with SSH requires a Tor pluggable transport setup.
# The architecture is: SSH → local SOCKS → obfs4proxy client → obfs4proxy server → SSH server

# Server side: run obfs4proxy as a standalone server (using the Tor PT spec)
# This is typically configured via a torrc-style config or lyrebird (the Go implementation)

# Client side: use lyrebird (modern obfs4 implementation) as a local proxy,
# then route SSH through it via ProxyCommand with ncat or socat
Host covert
    HostName your-server.com
    ProxyCommand socat - SOCKS4A:127.0.0.1:%h:%p,socksport=9050
