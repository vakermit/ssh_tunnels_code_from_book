#!/usr/bin/env bash
# Create chroot structure (root must own the chroot directory)
mkdir -p /sftp/client1/uploads
chown root:root /sftp/client1
chmod 755 /sftp/client1
chown client1:sftpusers /sftp/client1/uploads

# Create user
useradd -g sftpusers -s /usr/sbin/nologin -d /uploads client1
