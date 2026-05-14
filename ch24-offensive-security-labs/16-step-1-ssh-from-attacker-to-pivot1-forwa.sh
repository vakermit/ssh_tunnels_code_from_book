#!/usr/bin/env bash
# Step 1: SSH from attacker to pivot1, forwarding pivot2's SSH port
docker exec -it attacker bash
ssh -L 2222:172.16.20.200:22 -D 9050 pentest@172.16.10.100
# Password: pentest123

# Step 2: In a new terminal, SSH through the forward to pivot2
docker exec -it attacker bash
ssh -L 5432:172.16.30.50:5432 -D 9051 -p 2222 pentest@localhost
# Password: pentest123 (or whatever you set)

# Step 3: Access the target database through the full chain
docker exec -it attacker bash
psql -h localhost -p 5432 -U postgres
# Password: supersecretflag
# \l   — list databases
# \c ctf_flags
# SELECT * FROM flags;  (or whatever table exists)

# Step 4: Verify the chain by checking on each host
# On pivot1: ss -tlnp | grep ssh  (should show the SSH connection)
# On pivot2: ss -tlnp | grep ESTABLISHED  (should show connection to target)
