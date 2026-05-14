#!/usr/bin/env bash
# Modify pivot1 to not accept SSH from the DMZ
docker exec pivot1 bash -c "echo 'ListenAddress 172.16.20.100' >> /etc/ssh/sshd_config"
docker exec pivot1 service ssh restart

# Now the attacker CANNOT SSH to pivot1 directly
docker exec attacker ssh pentest@172.16.10.100
# Connection refused!
