#!/usr/bin/env bash
# PITFALL 1: ssh-agent not available in cron
# Solution: always use -i with explicit key path

# PITFALL 2: PATH not set in cron environment
# Solution: use full paths to everything
0 * * * * /usr/bin/ssh -i /home/user/.ssh/key user@server "/usr/bin/systemctl status app"

# PITFALL 3: TTY allocation fails (no terminal in cron)
# Solution: explicitly disable with -T (or use -tt to force if needed)
0 3 * * * /usr/bin/ssh -T -i /home/user/.ssh/key user@server "command"

# PITFALL 4: Locale/environment differences
# Solution: source profile or set explicitly
0 4 * * * /usr/bin/ssh -i /key user@server "source /etc/profile && /opt/app/bin/cleanup"
