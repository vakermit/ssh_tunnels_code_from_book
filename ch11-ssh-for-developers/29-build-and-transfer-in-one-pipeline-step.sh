#!/usr/bin/env bash
# Build and transfer in one pipeline step
tar czf - ./dist | ssh deploy@production "cd /opt/app && tar xzf -"

# Or with rsync for incremental updates
rsync -avz --delete \
  -e "ssh -i ~/.ssh/deploy_key" \
  ./dist/ deploy@production:/opt/app/dist/
