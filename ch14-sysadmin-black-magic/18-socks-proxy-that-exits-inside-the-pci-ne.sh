#!/usr/bin/env bash
# SOCKS proxy that exits inside the PCI network
ssh -D 1080 -J bastion1,bastion2,staging-gw pci-db

# Now you can browse web UIs inside the isolated PCI network
# through localhost:1080
