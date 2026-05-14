#!/usr/bin/env python3
"""reverse_tunnel.py — Programmatic SSH reverse port forwarding.

Equivalent to: ssh -R 8080:localhost:3000 remote-server.com
The remote server will listen on port 8080 and forward connections
back through the tunnel to your local port 3000.
"""

import paramiko
import select
import socket
import threading
import logging
import time
import sys

logging.basicConfig(level=logging.INFO, format="%(asctime)s [%(levelname)s] %(message)s")
logger = logging.getLogger(__name__)


class ReverseTunnel:
    """SSH Reverse Port Forward — equivalent to ssh -R.
    
    Makes a remote port forward connections back through the SSH
    tunnel to a local (or locally-reachable) target.
    """

    def __init__(
        self,
        ssh_host: str,
        ssh_port: int = 22,
        ssh_user: str = "root",
        ssh_key: str = None,
        ssh_password: str = None,
        remote_bind_port: int = 8080,
        local_host: str = "127.0.0.1",
        local_port: int = 3000,
    ):
        self.ssh_host = ssh_host
        self.ssh_port = ssh_port
        self.ssh_user = ssh_user
        self.ssh_key = ssh_key
        self.ssh_password = ssh_password
        self.remote_bind_port = remote_bind_port
        self.local_host = local_host
        self.local_port = local_port
        self._client = None
        self._transport = None
        self._running = False

    def _handle_reverse_channel(self, channel):
        """Handle a single reverse-forwarded connection."""
        try:
            sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
            sock.connect((self.local_host, self.local_port))
        except Exception as e:
            logger.error(f"Failed to connect to local target {self.local_host}:{self.local_port}: {e}")
            channel.close()
            return

        logger.info(f"Reverse tunnel connection: remote → local {self.local_host}:{self.local_port}")

        try:
            while True:
                r, _, _ = select.select([sock, channel], [], [], 1.0)
                if sock in r:
                    data = sock.recv(4096)
                    if not data:
                        break
                    channel.send(data)
                if channel in r:
                    data = channel.recv(4096)
                    if not data:
                        break
                    sock.sendall(data)
        except (OSError, EOFError):
            pass
        finally:
            sock.close()
            channel.close()

    def _accept_loop(self):
        """Accept incoming connections on the reverse-forwarded port."""
        while self._running:
            try:
                channel = self._transport.accept(timeout=1)
                if channel is None:
                    continue
                thread = threading.Thread(
                    target=self._handle_reverse_channel,
                    args=(channel,),
                    daemon=True,
                )
                thread.start()
            except Exception as e:
                if self._running:
                    logger.error(f"Accept error: {e}")
                break

    def start(self):
        """Start the reverse tunnel."""
        self._client = paramiko.SSHClient()
        self._client.set_missing_host_key_policy(paramiko.AutoAddPolicy())

        connect_kwargs = {
            "hostname": self.ssh_host,
            "port": self.ssh_port,
            "username": self.ssh_user,
        }
        if self.ssh_key:
            connect_kwargs["key_filename"] = self.ssh_key
        elif self.ssh_password:
            connect_kwargs["password"] = self.ssh_password

        self._client.connect(**connect_kwargs)
        self._transport = self._client.get_transport()

        # Request remote port forwarding
        self._transport.request_port_forward("", self.remote_bind_port)
        self._running = True

        logger.info(
            f"Reverse tunnel active: {self.ssh_host}:{self.remote_bind_port} → "
            f"{self.local_host}:{self.local_port}"
        )

        # Accept connections in background
        self._thread = threading.Thread(target=self._accept_loop, daemon=True)
        self._thread.start()

    def stop(self):
        """Stop the reverse tunnel."""
        self._running = False
        if self._transport:
            try:
                self._transport.cancel_port_forward("", self.remote_bind_port)
            except Exception:
                pass
            self._transport.close()
        if self._client:
            self._client.close()
        logger.info("Reverse tunnel stopped")

    def __enter__(self):
        self.start()
        return self

    def __exit__(self, *args):
        self.stop()


if __name__ == "__main__":
    # Equivalent to: ssh -R 8080:localhost:3000 bastion.example.com
    tunnel = ReverseTunnel(
        ssh_host="bastion.example.com",
        ssh_user="deploy",
        ssh_key="/home/user/.ssh/id_ed25519",
        remote_bind_port=8080,
        local_host="127.0.0.1",
        local_port=3000,
    )

    with tunnel:
        print(f"Remote server listening on {tunnel.ssh_host}:{tunnel.remote_bind_port}")
        print(f"Forwarding to local {tunnel.local_host}:{tunnel.local_port}")
        print("Press Ctrl+C to stop...")
        try:
            threading.Event().wait()
        except KeyboardInterrupt:
            print("\nShutting down.")
