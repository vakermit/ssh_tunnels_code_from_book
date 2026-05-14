#!/usr/bin/env bash
source ~/.zshrc  # or ~/.bashrc
tunnel-up        # Should connect and report server IP
tunnel-status    # Should confirm active tunnel
tunnel-down      # Should kill tunnel and disable proxy
tunnel-status    # Should report no tunnel
