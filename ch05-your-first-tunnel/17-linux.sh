#!/usr/bin/env bash
# Linux
ss -tlnp | grep 5432
# or
lsof -i :5432

# macOS
lsof -i :5432
