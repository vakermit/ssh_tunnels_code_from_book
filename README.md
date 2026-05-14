# SSH Tunneling for Fun and Profit — Code Examples

Companion code repository for the book **"SSH Tunneling for Fun and Profit"** by Hacker J. McHackerson.

## Structure

Each chapter has its own directory containing all code examples from that chapter:

```
ch01-welcome-to-the-underground/     # Chapter 1 examples
ch02-a-very-short-history-of-ssh/    # Chapter 2 examples
...
ch25-the-future-of-ssh/              # Chapter 25 examples
appendix-a-cheat-sheet/              # Appendix A examples
appendix-c-hardening-checklist/      # Appendix C examples
appendix-d-tunnel-cookbook/           # Appendix D recipes
appendix-e-troubleshooting/          # Appendix E debug commands
```

## File Types

- `.sh` — Bash/shell scripts and commands
- `.py` — Python scripts (Paramiko, Fabric, automation)
- `.yaml` — Configuration files (systemd, docker-compose, etc.)
- `.conf` — SSH and server configuration examples
- `.zeek` — Zeek detection scripts
- `.spl` — Splunk SPL queries

## Usage

Most `.sh` files are meant to be read and adapted, not executed blindly. They contain:
- SSH tunnel commands for specific scenarios
- Configuration snippets for `~/.ssh/config`
- Automation scripts for tunnel management
- Detection and monitoring scripts

**Always review and adapt examples to your environment before running them.**

## Disclaimer

These examples are for educational purposes and authorized testing only. See the book's legal disclaimer for full terms. Do not use these techniques on systems you do not own or have explicit written authorization to test.

## Stats

- **593** code examples
- **29** chapter directories
- Extracted from **110,000+ words** of technical content
