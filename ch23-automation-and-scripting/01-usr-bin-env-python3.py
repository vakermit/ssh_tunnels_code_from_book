#!/usr/bin/env python3
"""paramiko_basics.py — SSH connection fundamentals with Paramiko"""

import paramiko
import sys


def basic_connection():
    """Connect to a host, run a command, get output."""
    client = paramiko.SSHClient()
    
    # In production, use known_hosts. For labs, AutoAdd is fine.
    client.set_missing_host_key_policy(paramiko.AutoAddPolicy())
    
    try:
        client.connect(
            hostname="bastion.example.com",
            port=22,
            username="deploy",
            key_filename="/home/user/.ssh/id_ed25519",
            timeout=10,
        )
        
        # Execute a command
        stdin, stdout, stderr = client.exec_command("uname -a && uptime")
        
        print(f"STDOUT: {stdout.read().decode()}")
        print(f"STDERR: {stderr.read().decode()}")
        print(f"Exit code: {stdout.channel.recv_exit_status()}")
        
    except paramiko.AuthenticationException:
        print("Authentication failed — check your key/credentials", file=sys.stderr)
    except paramiko.SSHException as e:
        print(f"SSH error: {e}", file=sys.stderr)
    except TimeoutError:
        print("Connection timed out", file=sys.stderr)
    finally:
        client.close()


if __name__ == "__main__":
    basic_connection()
