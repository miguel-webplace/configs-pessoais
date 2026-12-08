#!/usr/bin/env bash
#
# installs and configures docker for current user

call_order() {
    echo "docker:8"
}

docker_source_write() {

    DOCKER_SOURCE="$HOME/../../etc/apt/sources.list.d/docker.sources"
    sed -i "s/docker-site/$(. /etc/os-release && echo "$VERSION_CODENAME")/" "$PCKG_FOLDER/docker.sources"
    sed -i "s/docker-arch/$(dpkg --print-architecture)/" "$PCKG_FOLDER/docker.sources"
    sudo cp "$PCKG_FOLDER/docker.sources" "$DOCKER_SOURCE"
}
docker_config() {
    PCKG_FOLDER="$(get_pckg_folder docker)"
    
    log "Installing docker"

    sudo apt install ca-certificates curl
    sudo install -m 0755 -d /etc/apt/keyrings
    sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
    sudo chmod a+r /etc/apt/keyrings/docker.asc

    docker_source_write
    sudo apt update

    sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    
    log "Configuring docker"
    sudo systemctl enable --now docker
    sudo groupadd docker
    sudo gpasswd -a $USER docker
    newgrp docker
    ok "Docker enabled to current user"
}
