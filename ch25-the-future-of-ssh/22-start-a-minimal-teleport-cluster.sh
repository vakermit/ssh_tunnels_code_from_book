#!/usr/bin/env bash
# Start a minimal Teleport cluster
docker run -d --name teleport \
    -p 3023:3023 -p 3024:3024 -p 3025:3025 -p 3080:3080 \
    -v /tmp/teleport:/var/lib/teleport \
    public.ecr.aws/gravitational/teleport:14 start

# Create a user and configure local auth
docker exec teleport tctl users add labuser --roles=access --logins=root,labuser

# Login (opens browser for auth)
tsh login --proxy=localhost:3080 --user=labuser --insecure

# List available nodes
tsh ls

# Establish a tunnel through Teleport's access layer
tsh ssh -L 5432:database.internal:5432 root@node-name

# Compare: standard SSH tunnel vs Teleport tunnel
# Standard:  ssh -L 5432:db:5432 user@bastion  (no audit, no policy, no session recording)
# Teleport:  tsh ssh -L 5432:db:5432 user@node  (full audit, RBAC, session recording)

# View audit log:
docker exec teleport tctl get events --since 1h
