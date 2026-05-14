#!/usr/bin/env bash
# /etc/fstab entry for permanent mount
user@server:/data /mnt/remote-data fuse.sshfs \
    defaults,_netdev,users,idmap=user,IdentityFile=/home/user/.ssh/mount_key,\
    reconnect,ServerAliveInterval=15,ServerAliveCountMax=3 0 0

# Or with systemd automount (mounts on first access):
# /etc/systemd/system/mnt-remote.automount
[Unit]
Description=Automount remote SSHFS

[Automount]
Where=/mnt/remote
TimeoutIdleSec=300

[Install]
WantedBy=multi-user.target
