#!/usr/bin/env bash
# Remove specific line:
sed -i 'Nd' ~/.ssh/known_hosts   # Replace N with line number
# Or use ssh-keygen:
ssh-keygen -R hostname
