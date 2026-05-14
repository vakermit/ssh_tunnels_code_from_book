#!/usr/bin/env bash
# ─── Full diagnostic one-liner ────────────────────────────────────────
PORT=8080; echo "=== Port $PORT ===" && \
    (ss -tlnp 2>/dev/null || netstat -tlnp 2>/dev/null) | grep $PORT && \
    nc -zv 127.0.0.1 $PORT 2>&1 && \
    echo "=== SSH processes ===" && \
    ps aux | grep "[s]sh.*$PORT"
