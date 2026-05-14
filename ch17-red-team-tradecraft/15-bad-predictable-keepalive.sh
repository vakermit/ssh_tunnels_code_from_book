#!/usr/bin/env bash
# Bad: predictable keepalive
ServerAliveInterval 30

# Better: use a less common interval that blends with typical web patterns
ServerAliveInterval 45

# Best for long-term operations: randomize at the application level
# (requires custom wrapper, or accept that SSH keepalives are what they are)
