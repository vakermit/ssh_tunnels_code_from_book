#!/usr/bin/env python3
"""legacy_tunnel.py — Automate SSH tunnel through password-only systems."""

import pexpect
import sys
import time
import os


def establish_legacy_tunnel(
    host: str,
    user: str,
    password: str,
    local_port: int,
    remote_target: str,
    timeout: int = 30,
) -> pexpect.spawn:
    """Establish an SSH tunnel through a system requiring password auth.
    
    Returns the pexpect child process (keep it alive to maintain the tunnel).
    """
    cmd = f"ssh -N -L {local_port}:{remote_target} {user}@{host}"
    
    child = pexpect.spawn(cmd, timeout=timeout)
    
    # Optional: log all interaction for debugging
    # child.logfile = open("/tmp/legacy-tunnel-debug.log", "wb")
    
    patterns = [
        "yes/no",           # Host key prompt
        "[Pp]assword:",     # Password prompt
        "Permission denied",
        pexpect.TIMEOUT,
        pexpect.EOF,
    ]
    
    while True:
        index = child.expect(patterns)
        
        if index == 0:  # Host key verification
            child.sendline("yes")
            continue
        elif index == 1:  # Password prompt
            child.sendline(password)
            # After sending password, wait a moment to see if it fails
            time.sleep(2)
            if child.isalive():
                # Tunnel is running (ssh -N produces no output on success)
                return child
            else:
                raise RuntimeError("SSH process died after sending password")
        elif index == 2:  # Permission denied
            child.close()
            raise PermissionError("Authentication failed")
        elif index == 3:  # Timeout
            child.close()
            raise TimeoutError("Connection timed out")
        elif index == 4:  # EOF
            child.close()
            raise ConnectionError("Connection closed unexpectedly")


if __name__ == "__main__":
    # DON'T hardcode passwords in scripts. Use env vars or a secrets manager.
    password = os.environ.get("LEGACY_SSH_PASSWORD")
    if not password:
        import getpass
        password = getpass.getpass("SSH Password: ")
    
    try:
        child = establish_legacy_tunnel(
            host="legacy-firewall.corp.local",
            user="admin",
            password=password,
            local_port=13389,
            remote_target="windows-server.internal:3389",
        )
        
        print(f"Tunnel active: localhost:13389 -> windows-server.internal:3389")
        print("Press Ctrl+C to close...")
        
        # Keep alive
        while child.isalive():
            time.sleep(5)
            
    except KeyboardInterrupt:
        print("\nClosing tunnel...")
    except Exception as e:
        print(f"Error: {e}", file=sys.stderr)
        sys.exit(1)
    finally:
        if 'child' in locals():
            child.close()
