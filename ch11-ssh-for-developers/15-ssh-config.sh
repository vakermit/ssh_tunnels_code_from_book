#!/usr/bin/env bash
# ~/.ssh/config

# Personal GitHub
Host github.com-personal
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_personal

# Work GitHub
Host github.com-work
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_ed25519_work

# Client GitLab
Host gitlab.client.com
    HostName gitlab.client.com
    User git
    IdentityFile ~/.ssh/id_ed25519_client
    ProxyJump client-vpn
