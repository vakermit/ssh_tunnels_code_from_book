#!/usr/bin/env bash
# rsync to the final destination, jumping through everything
rsync -avz -e "ssh -J bastion1,bastion2,staging-gw" \
    ./deploy-package.tar.gz \
    pci-db:/tmp/

# Or use scp with jump:
scp -J bastion1,bastion2,staging-gw \
    config-update.yaml \
    pci-db:/etc/app/
