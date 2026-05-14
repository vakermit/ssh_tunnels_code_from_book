#!/usr/bin/env python3
@task  
def sync_configs(ctx, hosts=""):
    """Upload configuration files to fleet hosts."""
    host_list = hosts.split(",")
    group = ThreadingGroup(*host_list, user="deploy")
    
    for conn in group:
        # Upload a file
        conn.put("configs/nginx.conf", "/etc/nginx/nginx.conf")
        conn.put("configs/app.env", "/opt/app/.env")
        
        # Download for backup
        conn.get("/etc/ssh/sshd_config", f"backups/{conn.host}-sshd_config")
        
        # Restart to pick up changes
        conn.sudo("systemctl reload nginx")
