#!/usr/bin/env bash
# ~/.ssh/config
Host github.com-personal
    Hostname github.com
    User git
    IdentityFile ~/.ssh/github_personal
    IdentitiesOnly yes

Host github.com-work
    Hostname github.com
    User git
    IdentityFile ~/.ssh/github_work
    IdentitiesOnly yes
