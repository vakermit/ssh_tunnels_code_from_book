event connection_state_remove(c: connection) {
    if ( ! c?$service || "ssh" !in c$service )
        return;
    
    if ( ! c?$duration || ! c$conn?$orig_ip_bytes || ! c$conn?$resp_ip_bytes )
        return;
    
    local duration = c$duration;
    local orig_bytes = c$conn$orig_ip_bytes;
    local resp_bytes = c$conn$resp_ip_bytes;
    
    if ( duration > 0sec ) {
        local bytes_per_sec = (orig_bytes + resp_bytes) / interval_to_double(duration);
        
        # Interactive SSH rarely sustains more than 10KB/s average
        if ( bytes_per_sec > 10000 && duration > 5min ) {
            NOTICE([$note=SSH_Possible_Tunnel,
                    $msg=fmt("SSH connection averaging %.2f bytes/sec over %s - possible tunnel",
                             bytes_per_sec, duration),
                    $conn=c]);
        }
    }
}
