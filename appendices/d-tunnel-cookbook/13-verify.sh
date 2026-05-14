#!/usr/bin/env bash
ss -tlnp | grep 5433
journalctl --user -u ssh-tunnel-db.service -f
