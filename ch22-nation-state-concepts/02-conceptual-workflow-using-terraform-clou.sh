#!/usr/bin/env bash
# Conceptual workflow (using Terraform/cloud API):
# 1. Provision VPS with SSH configured
# 2. Perform operation (establish tunnel, transfer data)
# 3. Destroy VPS
# Total lifetime: minutes to hours

# Example with a cloud provider API (conceptual):
create_instance() {
    # Provision minimal VPS
    INSTANCE_ID=$(cloud-cli create-instance \
        --image ubuntu-minimal \
        --size smallest \
        --region random-from-list \
        --ssh-key "$(cat /tmp/ephemeral_key.pub)" \
        --user-data '#!/bin/bash
            apt-get install -y openssh-server
            echo "AllowTcpForwarding yes" >> /etc/ssh/sshd_config
            systemctl restart sshd')
    
    # Wait for ready
    cloud-cli wait-for-ready $INSTANCE_ID
    
    # Get IP
    cloud-cli get-ip $INSTANCE_ID
}

destroy_instance() {
    # Secure wipe before destruction
    ssh user@$IP "shred -vfz -n 3 /var/log/*; sync"
    cloud-cli destroy-instance $INSTANCE_ID --confirm
}
