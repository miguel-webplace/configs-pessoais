#!/usr/bin/env bash
#
# installs and configures docker for current user


docker_config() {
    DOCKER_SOURCE=<<EOF
    Types: deb
    URIs: https://download.docker.com/linux/debian
    Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
    Components: stable
    Architectures: $(dpkg --print-architecture)
    Signed-By: /etc/apt/keyrings/docker.asc
    EOF
    PCKG_FOLDER="$SCRIPT_DIR/configs/docker"

    log "Installing docker"

    sudo apt install ca-certificates curl
    sudo install -m 0755 -d /etc/apt/keyrings
    sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
    sudo chmod a+r /etc/apt/keyrings/docker.asc
    
    sudo tee /etc/apt/sources.list.d/docker.sources $DOCKER_SOURCE
    sudo apt update

    sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    
    log "Configuring docker"
    sudo systemctl enable --now docker
    sudo groupadd docker
    sudo gpasswd -a $USER docker
    newgrp docker
    ok "Docker enabled to current user"
}
