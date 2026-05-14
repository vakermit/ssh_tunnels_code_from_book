#!/usr/bin/env bash
# Better: Use Docker's native SSH transport (no tunnel needed):
docker -H ssh://user@docker-host ps
docker -H ssh://user@docker-host compose up -d

# Set as context:
docker context create remote --docker "host=ssh://user@docker-host"
docker context use remote
docker ps  # Now uses remote Docker
