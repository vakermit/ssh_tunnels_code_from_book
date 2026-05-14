#!/usr/bin/env bash
# ─── Check 1: Is the local port listening? ────────────────────────────
ss -tlnp | grep 8080         # Linux
lsof -i :8080                # macOS
netstat -an | grep 8080      # Universal

# ─── Check 2: Is the SSH process alive? ───────────────────────────────
ps aux | grep "[s]sh.*-L"    # Find tunnel processes
ps aux | grep "[s]sh.*-D"    # Find SOCKS processes
ps aux | grep "[s]sh.*-R"    # Find reverse tunnel processes

# ─── Check 3: Can you connect to the local port? ──────────────────────
nc -zv 127.0.0.1 8080        # TCP connection test
curl -s http://127.0.0.1:8080/health  # HTTP health check

# ─── Check 4: SSH escape sequence — list active forwards ──────────────
# In active SSH session, press Enter then:
# ~#
# Shows all active forwarded connections

# ─── Check 5: Verbose SSH output ──────────────────────────────────────
# Restart tunnel with -v to see forwarding activity:
ssh -v -L 8080:target:80 user@host -N 2>&1 | grep -i "channel\|forward\|open"

# ─── Check 6: Test end-to-end through tunnel ──────────────────────────
# From the SSH server, can it reach the target?
ssh user@host 'nc -zv target-host 80'

# ─── Check 7: Check for port conflicts ────────────────────────────────
# Something else using the port?
lsof -i :8080 | head -5

# ─── Check 8: Check SSH multiplexing status ───────────────────────────
ssh -S ~/.ssh/sockets/user@host-22 -O check user@host
