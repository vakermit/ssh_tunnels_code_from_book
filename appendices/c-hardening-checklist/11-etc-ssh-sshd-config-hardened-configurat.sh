#!/usr/bin/env bash
# /etc/ssh/sshd_config — Hardened configuration
# Generated for: SSH Tunneling for Fun and Profit

# ─── Network ──────────────────────────────────────────────────────────
Port 22
ListenAddress 0.0.0.0
AddressFamily inet

# ─── Host Keys ────────────────────────────────────────────────────────
HostKey /etc/ssh/ssh_host_ed25519_key
HostKey /etc/ssh/ssh_host_rsa_key

# ─── Cryptography ─────────────────────────────────────────────────────
KexAlgorithms sntrup761x25519-sha512@openssh.com,\
curve25519-sha256,curve25519-sha256@libssh.org
Ciphers chacha20-poly1305@openssh.com,\
aes256-gcm@openssh.com,aes128-gcm@openssh.com
MACs hmac-sha2-512-etm@openssh.com,\
hmac-sha2-256-etm@openssh.com
HostKeyAlgorithms ssh-ed25519-cert-v01@openssh.com,\
ssh-ed25519,rsa-sha2-512-cert-v01@openssh.com,\
rsa-sha2-512,rsa-sha2-256
PubkeyAcceptedAlgorithms ssh-ed25519-cert-v01@openssh.com,\
sk-ssh-ed25519-cert-v01@openssh.com,ssh-ed25519,\
sk-ssh-ed25519@openssh.com,rsa-sha2-512,rsa-sha2-256
RekeyLimit 1G 1h

# ─── Authentication ───────────────────────────────────────────────────
PermitRootLogin no
PubkeyAuthentication yes
PasswordAuthentication no
KbdInteractiveAuthentication no
PermitEmptyPasswords no
HostbasedAuthentication no
IgnoreRhosts yes
MaxAuthTries 3
MaxSessions 3
LoginGraceTime 30
AuthenticationMethods publickey
StrictModes yes

# ─── Authorization ────────────────────────────────────────────────────
AllowGroups ssh-users
# DenyUsers nobody

# ─── Forwarding ───────────────────────────────────────────────────────
AllowTcpForwarding no
AllowAgentForwarding no
AllowStreamLocalForwarding no
GatewayPorts no
PermitTunnel no
X11Forwarding no
PermitUserEnvironment no
DisableForwarding no

# ─── Session ──────────────────────────────────────────────────────────
ClientAliveInterval 300
ClientAliveCountMax 2
TCPKeepAlive yes
Compression no
MaxStartups 3:50:10
Banner /etc/ssh/banner.txt
PrintLastLog yes
PrintMotd no
UsePAM yes

# ─── Logging ──────────────────────────────────────────────────────────
SyslogFacility AUTH
LogLevel VERBOSE

# ─── Match Blocks (per-user overrides) ────────────────────────────────
# Allow tunnel user to forward
Match User tunnel
    AllowTcpForwarding yes
    PermitOpen localhost:*
    X11Forwarding no
    AllowAgentForwarding no
    ForceCommand /bin/false

# SFTP-only users
Match Group sftp-only
    ForceCommand internal-sftp
    ChrootDirectory /srv/sftp/%u
    AllowTcpForwarding no
    AllowAgentForwarding no
    X11Forwarding no
    PermitTunnel no
