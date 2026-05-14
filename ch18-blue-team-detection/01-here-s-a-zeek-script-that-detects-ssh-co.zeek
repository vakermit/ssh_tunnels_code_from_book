@load base/protocols/ssh

module SSH_Tunnel_Detect;

export {
    redef enum Notice::Type += {
        SSH_Possible_Tunnel,
        SSH_Long_Connection,
    };
    
    # Threshold: connections longer than this are flagged
    const long_connection_threshold = 4hr &redef;
    
    # Threshold: bytes per minute that suggest a tunnel
    const bytes_per_min_threshold = 500000 &redef;  # 500KB/min
}

event ssh_auth_successful(c: connection, auth_success: bool) {
    if ( auth_success ) {
        # Schedule a check for long-lived connections
        schedule long_connection_threshold {
            check_ssh_duration(c$uid, c$id)
        };
    }
}

# Note: ssh_auth_successful requires loading the SSH analyzer.
# In Zeek 5.x+, use the 'ssh' package: @load base/protocols/ssh

event check_ssh_duration(uid: string, id: conn_id) {
    # If the connection is still active after threshold, flag it
    if ( connection_exists(id) ) {
        NOTICE([$note=SSH_Long_Connection,
                $msg=fmt("SSH connection %s has been active for over %s", uid, long_connection_threshold),
                $id=id]);
    }
}
