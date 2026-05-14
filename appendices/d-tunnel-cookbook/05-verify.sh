#!/usr/bin/env bash
pg_isready -h 127.0.0.1 -p 5433
# Expected: 127.0.0.1:5433 - accepting connections
