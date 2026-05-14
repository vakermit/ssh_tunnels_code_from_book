#!/usr/bin/env bash
# ~/.ssh/config
Host bastion1
    Hostname bastion.company.com
    User admin
    IdentityFile ~/.ssh/bastion1_key

Host bastion2
    Hostname 10.0.1.5
    User jumper
    ProxyJump bastion1
    IdentityFile ~/.ssh/bastion2_key

Host staging-gw
    Hostname 172.16.0.1
    User deployer
    ProxyJump bastion2
    IdentityFile ~/.ssh/staging_key

Host pci-db
    Hostname 172.16.5.20
    User dbadmin
    ProxyJump staging-gw
    IdentityFile ~/.ssh/pci_key
    LocalForward 5432 localhost:5432
