# Dockerfile.pivot — SSH-enabled pivot host
FROM ubuntu:22.04

RUN apt-get update && apt-get install -y \
    openssh-server \
    openssh-client \
    net-tools \
    iputils-ping \
    tcpdump \
    curl \
    && mkdir /run/sshd \
    && echo 'root:toor' | chpasswd \
    && sed -i 's/#PermitRootLogin.*/PermitRootLogin yes/' /etc/ssh/sshd_config \
    && sed -i 's/#PasswordAuthentication.*/PasswordAuthentication yes/' /etc/ssh/sshd_config \
    && echo 'GatewayPorts yes' >> /etc/ssh/sshd_config \
    && echo 'AllowTcpForwarding yes' >> /etc/ssh/sshd_config

# Create a low-privilege user (more realistic)
RUN useradd -m -s /bin/bash pentest && echo 'pentest:pentest123' | chpasswd

EXPOSE 22
CMD ["/usr/sbin/sshd", "-D"]
