# Base Ubuntu
FROM ubuntu:22.04

# ------------------------------
# Variables
# ------------------------------
ENV DEBIAN_FRONTEND=noninteractive
ENV USER="coder"
ENV PASSWORD="coder"
ENV HOME="/home/$USER"

# ------------------------------
# 1. Mise à jour et installation des paquets essentiels
# ------------------------------
RUN apt-get update -y && \
    apt-get install -y \
        sudo \
        wget \
        curl \
        git \
        unzip \
        python3-pip \
        qemu qemu-kvm qemu-system-x86 qemu-utils \
        vim \
        neofetch \
        ca-certificates \
        software-properties-common \
        net-tools \
        iproute2 \
        xfce4-terminal \
        bash-completion \
        && apt-get clean && rm -rf /var/lib/apt/lists/*

# ------------------------------
# 2. Création de l'utilisateur avec sudo
# ------------------------------
RUN useradd -m -s /bin/bash $USER && \
    echo "$USER:$PASSWORD" | chpasswd && \
    adduser $USER sudo

WORKDIR $HOME
USER $USER

# ------------------------------
# 3. Installer Code Server
# ------------------------------
RUN curl -fsSL https://code-server.dev/install.sh | sh

# ------------------------------
# 4. Exposer le port de Code Server
# ------------------------------
EXPOSE 8080

# ------------------------------
# 5. Commande par défaut : lancer Code Server
# ------------------------------
CMD ["code-server", "--bind-addr", "0.0.0.0:8080", "--auth", "password"]
