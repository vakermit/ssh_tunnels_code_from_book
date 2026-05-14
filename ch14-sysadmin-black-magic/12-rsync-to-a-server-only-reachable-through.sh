#!/usr/bin/env bash
# rsync to a server only reachable through a bastion
rsync -avz -e "ssh -J bastion-user@bastion-host" \
    ./deploy/ internal-server:/var/www/app/
