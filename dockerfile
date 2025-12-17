FROM ubuntu:22.04

# Install everything
RUN apt-get update && apt-get install -y \
    sudo \
    wget \
    curl \
    git \
    vim \
    nano \
    htop \
    python3 \
    python3-pip \
    nodejs \
    npm \
    openssh-server \
    neofetch \
    && rm -rf /var/lib/apt/lists/*

# Create user with sudo
RUN useradd -m -s /bin/bash user && \
    echo "user ALL=(ALL) NOPASSWD:ALL" >> /etc/sudoers && \
    echo "user:password123" | chpasswd

# Setup SSH
RUN mkdir /var/run/sshd && \
    echo "PermitRootLogin no" >> /etc/ssh/sshd_config && \
    echo "PasswordAuthentication yes" >> /etc/ssh/sshd_config

# Install web terminal (ttyd)
RUN wget https://github.com/tsl0922/ttyd/releases/latest/download/ttyd.x86_64 \
    -O /usr/local/bin/ttyd && \
    chmod +x /usr/local/bin/ttyd

# Create startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 10000 22

CMD ["/start.sh"]
