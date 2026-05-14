#!/usr/bin/env python3
"""webhook_tunnel_server.py — Create SSH tunnels on demand via HTTP API.

POST /tunnel/create — Create a new tunnel
POST /tunnel/destroy — Tear down a tunnel
GET  /tunnel/status  — List active tunnels

This is useful for:
- CI/CD pipelines that need temporary database access
- On-call tools that need to reach internal services
- Developer environments that spin up tunnels on demand
"""

from flask import Flask, request, jsonify
import subprocess
import os
import signal
import json

app = Flask(__name__)

# In-memory tunnel registry (use Redis in production)
active_tunnels = {}


@app.route("/tunnel/create", methods=["POST"])
def create_tunnel():
    """Create a new SSH tunnel.
    
    Expected JSON body:
    {
        "name": "prod-db",
        "ssh_host": "bastion.example.com",
        "ssh_user": "deploy",
        "local_port": 15432,
        "remote_host": "db.internal",
        "remote_port": 5432,
        "ssh_key": "/secrets/deploy_key"
    }
    """
    data = request.json
    name = data["name"]
    
    if name in active_tunnels:
        return jsonify({"error": "Tunnel already exists", "name": name}), 409
    
    cmd = [
        "ssh", "-f", "-N",
        "-o", "StrictHostKeyChecking=accept-new",
        "-o", "ExitOnForwardFailure=yes",
        "-o", "ServerAliveInterval=15",
        "-i", data.get("ssh_key", os.path.expanduser("~/.ssh/id_ed25519")),
        "-L", f"{data['local_port']}:{data['remote_host']}:{data['remote_port']}",
        f"{data['ssh_user']}@{data['ssh_host']}",
    ]
    
    try:
        proc = subprocess.Popen(cmd)
        proc.wait(timeout=10)
        
        if proc.returncode != 0:
            return jsonify({"error": "Failed to establish tunnel"}), 500
        
        # Find the SSH process PID
        result = subprocess.run(
            ["pgrep", "-f", f"-L {data['local_port']}:{data['remote_host']}"],
            capture_output=True, text=True,
        )
        pid = int(result.stdout.strip().split('\n')[0]) if result.stdout.strip() else None
        
        active_tunnels[name] = {
            "pid": pid,
            "local_port": data["local_port"],
            "target": f"{data['remote_host']}:{data['remote_port']}",
            "via": data["ssh_host"],
        }
        
        return jsonify({"status": "created", "tunnel": active_tunnels[name]}), 201
        
    except Exception as e:
        return jsonify({"error": str(e)}), 500


@app.route("/tunnel/destroy", methods=["POST"])
def destroy_tunnel():
    """Destroy an active tunnel."""
    name = request.json.get("name")
    
    if name not in active_tunnels:
        return jsonify({"error": "Tunnel not found"}), 404
    
    tunnel = active_tunnels.pop(name)
    if tunnel["pid"]:
        try:
            os.kill(tunnel["pid"], signal.SIGTERM)
        except ProcessLookupError:
            pass
    
    return jsonify({"status": "destroyed", "name": name})


@app.route("/tunnel/status", methods=["GET"])
def tunnel_status():
    """List all active tunnels."""
    return jsonify({"tunnels": active_tunnels})


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=9090)
