#!/usr/bin/env bash
Host dev-server
    HostName 10.0.1.50
    User yourname
    IdentityFile ~/.ssh/id_ed25519
    ForwardAgent yes
    # Auto-forward your dev server ports
    LocalForward 3000 localhost:3000
    LocalForward 8080 localhost:8080
    LocalForward 5173 localhost:5173
