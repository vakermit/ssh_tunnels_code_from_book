#!/usr/bin/env bash
# Minecraft server (TCP, easy):
ssh -L 25565:minecraft.internal:25565 bastion -N

# Factorio (TCP):
ssh -L 34197:factorio-server.internal:34197 bastion -N

# For games that use UDP (most multiplayer games)... 
# you'll need the socat UDP-to-TCP trick or a proper VPN tunnel (Chapter 9)
