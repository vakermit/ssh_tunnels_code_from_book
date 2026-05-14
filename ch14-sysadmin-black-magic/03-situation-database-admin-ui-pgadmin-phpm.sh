#!/usr/bin/env bash
# Situation: Database admin UI (pgAdmin, phpMyAdmin) is down
# But the database itself is fine
ssh -L 5432:localhost:5432 db-server

# Now connect your local pgAdmin/DBeaver to localhost:5432
# Full database access without the web UI
