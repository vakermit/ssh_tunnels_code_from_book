#!/usr/bin/env bash
# Open tunnel in background
ssh -f -N -L 15432:db.internal:5432 -i ~/.ssh/deploy_key bastion

# Run migrations through the tunnel
DATABASE_URL="postgresql://user:pass@localhost:15432/mydb" \
  npx prisma migrate deploy

# Clean up
kill $(pgrep -f "ssh.*15432.*bastion")
