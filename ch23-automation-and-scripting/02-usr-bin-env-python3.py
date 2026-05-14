#!/usr/bin/env python3
"""forward_tunnel.py — Programmatic SSH local port forwarding with Paramiko.

Usage:
    python forward_tunnel.py

This creates a local tunnel equivalent to:
    ssh -L 15432:db-primary.internal:5432 bastion.example.com
"""

import paramiko
import select
import socket
import socketserver
import threading
import sys
import logging

logging.basicConfig(level=logging.INFO, format="%(asctime)s [%(levelname)s] %(message)s")
logger = logging.getLogger(__name__)


class ForwardTunnelHandler(socketserver.BaseRequestHandler):
    """Handle a single forwarded connection."""

    def handle(self):
        try:
            channel = self.ssh_transport.open_channel(
                "direct-tcpip",
                (self.chain_host, self.chain_port),
                self.request.getpeername(),
            )
        except Exception as e:
            logger.error(f"Failed to open channel: {e}")
            return

        if channel is None:
            logger.error("Channel open was rejected by SSH server")
            return

        logger.info(
            f"Tunnel open: {self.request.getpeername()} → "
            f"{self.chain_host}:{self.chain_port}"
        )

        try:
            while True:
                r, _, _ = select.select([self.request, channel], [], [], 1.0)
                if self.request in r:
                    data = self.request.recv(4096)
                    if not data:
                        break
                    channel.send(data)
                if channel in r:
                    data = channel.recv(4096)
                    if not data:
                        break
                    self.request.sendall(data)
        except (OSError, EOFError):
            pass
        finally:
            channel.close()
            self.request.close()
            logger.info("Tunnel connection closed")


class ForwardTunnel:
    """SSH Local Port Forward — equivalent to ssh -L.
    
    Creates a local listening socket that forwards connections through
    an SSH tunnel to a remote target host:port.
    """

    def __init__(
        self,
        ssh_host: str,
        ssh_port: int = 22,
        ssh_user: str = "root",
        ssh_key: str = None,
        ssh_password: str = None,
        local_port: int = 0,
        remote_host: str = "127.0.0.1",
        remote_port: int = 80,
    ):
        self.ssh_host = ssh_host
        self.ssh_port = ssh_port
        self.ssh_user = ssh_user
        self.ssh_key = ssh_key
        self.ssh_password = ssh_password
        self.local_port = local_port
        self.remote_host = remote_host
        self.remote_port = remote_port
        self._client = None
        self._transport = None
        self._server = None
        self._thread = None

    def start(self) -> int:
        """Start the tunnel. Returns the actual local port being used."""
        # Establish SSH connection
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

        # Create the local forwarding server
        class Handler(ForwardTunnelHandler):
            ssh_transport = self._transport
            chain_host = self.remote_host
            chain_port = self.remote_port

        self._server = socketserver.ThreadingTCPServer(("127.0.0.1", self.local_port), Handler)
        self._server.daemon_threads = True
        
        # Get the actual assigned port (useful if local_port was 0)
        self.local_port = self._server.server_address[1]

        # Run in background thread
        self._thread = threading.Thread(target=self._server.serve_forever, daemon=True)
        self._thread.start()

        logger.info(
            f"Forward tunnel active: localhost:{self.local_port} → "
            f"{self.remote_host}:{self.remote_port} (via {self.ssh_host})"
        )
        return self.local_port

    def stop(self):
        """Shut down the tunnel."""
        if self._server:
            self._server.shutdown()
        if self._transport:
            self._transport.close()
        if self._client:
            self._client.close()
        logger.info("Tunnel stopped")

    def __enter__(self):
        self.start()
        return self

    def __exit__(self, *args):
        self.stop()


# Usage example
if __name__ == "__main__":
    # This is equivalent to: ssh -L 15432:db-primary.internal:5432 bastion.example.com
    tunnel = ForwardTunnel(
        ssh_host="bastion.example.com",
        ssh_user="deploy",
        ssh_key="/home/user/.ssh/id_ed25519",
        local_port=15432,
        remote_host="db-primary.internal",
        remote_port=5432,
    )

    with tunnel:
        print(f"Tunnel listening on localhost:{tunnel.local_port}")
        print("Press Ctrl+C to stop...")
        try:
            # Keep alive — in a real app, you'd do work here
            threading.Event().wait()
        except KeyboardInterrupt:
            print("\nShutting down.")
