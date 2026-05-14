#!/usr/bin/env python3
"""fabfile.py — Fabric tasks for SSH-tunneled deployments.

Usage:
    fab deploy --hosts bastion.example.com
    fab tunnel-and-migrate
    fab health-check --hosts server1,server2,server3
"""

from fabric import Connection, task, SerialGroup, ThreadingGroup
from invoke import Responder
import time


@task
def deploy(ctx, branch="main", environment="staging"):
    """Deploy application via SSH tunnel to internal hosts."""
    bastion = Connection(
        "bastion.example.com",
        user="deploy",
        connect_kwargs={"key_filename": "/home/user/.ssh/deploy_ed25519"},
    )
    
    # Run commands through the bastion
    with bastion:
        # Forward local port to the internal app server
        with bastion.forward_local(
            local_port=2222,
            remote_port=22,
            remote_host="app-server.internal",
        ):
            # Now connect to the app server through the tunnel
            app = Connection(
                "localhost",
                port=2222,
                user="deploy",
                connect_kwargs={"key_filename": "/home/user/.ssh/deploy_ed25519"},
            )
            
            with app:
                # Pull latest code
                app.run(f"cd /opt/app && git fetch && git checkout {branch} && git pull")
                
                # Install dependencies
                app.run("cd /opt/app && pip install -r requirements.txt")
                
                # Run migrations
                app.run("cd /opt/app && python manage.py migrate --noinput")
                
                # Restart services
                app.sudo("systemctl restart app-server")
                
                # Verify
                result = app.run("curl -s -o /dev/null -w '%{http_code}' http://localhost:8000/health")
                if result.stdout.strip() != "200":
                    raise RuntimeError(f"Health check failed: got {result.stdout}")
                
                print(f"Successfully deployed {branch} to {environment}")


@task
def health_check(ctx, hosts=""):
    """Check health across multiple hosts in parallel."""
    host_list = hosts.split(",") if hosts else ["web1", "web2", "web3"]
    
    # ThreadingGroup runs commands in parallel across all hosts
    group = ThreadingGroup(
        *host_list,
        user="monitor",
        connect_kwargs={"key_filename": "/home/user/.ssh/monitor_ed25519"},
    )
    
    results = group.run("uptime && free -m | grep Mem && df -h / | tail -1", hide=True)
    
    for conn, result in results.items():
        print(f"\n{'═' * 40}")
        print(f" {conn.host}")
        print(f"{'═' * 40}")
        print(result.stdout)


@task
def tunnel_and_migrate(ctx):
    """Set up tunnel, run database migration, tear down."""
    bastion = Connection(
        "bastion.prod.example.com",
        user="deploy",
        connect_kwargs={"key_filename": "/home/user/.ssh/prod_ed25519"},
    )
    
    with bastion.forward_local(
        local_port=15432,
        remote_port=5432,
        remote_host="db-primary.internal",
    ):
        print("Tunnel established to database")
        
        # Now run migration against localhost:15432
        import os
        from invoke import run
        db_password = os.environ["DB_PASSWORD"]  # Never hardcode credentials
        result = run(
            f"DATABASE_URL=postgresql://deploy:{db_password}@localhost:15432/appdb "
            "alembic upgrade head",
            warn=True,
        )
        
        if result.failed:
            print(f"Migration failed: {result.stderr}")
            raise SystemExit(1)
        
        print("Migration completed successfully")


@task
def distribute_keys(ctx, hosts="", pubkey_path="~/.ssh/new_key.pub"):
    """Distribute an SSH public key to multiple hosts."""
    import os
    
    host_list = hosts.split(",")
    pubkey = open(os.path.expanduser(pubkey_path)).read().strip()
    
    group = ThreadingGroup(
        *host_list,
        user="admin",
        connect_kwargs={"key_filename": "/home/user/.ssh/admin_ed25519"},
    )
    
    cmd = f'grep -qF "{pubkey}" ~/.ssh/authorized_keys 2>/dev/null || echo "{pubkey}" >> ~/.ssh/authorized_keys'
    results = group.run(cmd, hide=True, warn=True)
    
    for conn, result in results.items():
        status = "OK" if result.ok else "FAILED"
        print(f"  {conn.host}: {status}")
