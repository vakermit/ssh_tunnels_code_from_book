#!/usr/bin/env bash
# Spin up the lab
docker compose up -d

# Verify connectivity
docker exec attacker ping -c 2 172.16.10.100   # Attacker → Pivot1 (should work)
docker exec attacker ping -c 2 172.16.20.200   # Attacker → Pivot2 (should FAIL)
docker exec attacker ping -c 2 172.16.30.50    # Attacker → Target (should FAIL)
docker exec pivot1 ping -c 2 172.16.20.200     # Pivot1 → Pivot2 (should work)
docker exec pivot2 ping -c 2 172.16.30.50      # Pivot2 → Target (should work)
