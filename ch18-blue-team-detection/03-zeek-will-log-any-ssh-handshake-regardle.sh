#!/usr/bin/env bash
# Zeek will log any SSH handshake regardless of port
# Check ssh.log for connections on non-standard ports
cat ssh.log | zeek-cut id.resp_p | sort | uniq -c | sort -rn | head
