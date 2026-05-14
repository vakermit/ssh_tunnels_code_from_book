#!/usr/bin/expect -f
#
# tunnel-through-legacy.exp — Establish SSH tunnel through a system that requires
# interactive password authentication (when you can't use keys)
#

set timeout 30
set host [lindex $argv 0]
set user [lindex $argv 1]
set pass [lindex $argv 2]
set local_port [lindex $argv 3]
set remote_target [lindex $argv 4]

if {$host == ""} {
    puts "Usage: tunnel-through-legacy.exp host user pass local_port remote_host:port"
    exit 1
}

# Start the SSH tunnel
spawn ssh -N -L ${local_port}:${remote_target} ${user}@${host}

# Handle various prompts
expect {
    "yes/no" {
        # Host key verification
        send "yes\r"
        exp_continue
    }
    "password:" {
        send "${pass}\r"
        exp_continue
    }
    "Password:" {
        send "${pass}\r"
        exp_continue
    }
    "Permission denied" {
        puts "ERROR: Authentication failed"
        exit 1
    }
    timeout {
        puts "ERROR: Connection timed out"
        exit 1
    }
    eof {
        puts "ERROR: Connection closed unexpectedly"
        exit 1
    }
    -re ".*\r" {
        # Tunnel established (SSH -N doesn't produce output, so we wait)
    }
}

# Keep the tunnel alive
puts "Tunnel established: localhost:${local_port} -> ${remote_target} (via ${host})"
interact
