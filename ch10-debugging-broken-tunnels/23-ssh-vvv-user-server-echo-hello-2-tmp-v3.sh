#!/usr/bin/env bash
wc -l /tmp/v1.log /tmp/v2.log /tmp/v3.log
diff /tmp/v1.log /tmp/v2.log | head -50
