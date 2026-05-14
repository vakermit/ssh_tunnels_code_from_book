#!/usr/bin/env bash
# Simple: device ID maps directly to port
# Device serial "A001" → port 10001
# Device serial "A002" → port 10002

# Or hash-based for non-sequential IDs:
PORT=$((10000 + $(echo -n "$DEVICE_ID" | md5sum | tr -d 'a-f' | cut -c1-4)))
