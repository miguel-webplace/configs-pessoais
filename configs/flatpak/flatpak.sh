#!/usr/bin/env bash
#
# configures flatpak remote repository

call_order() {
    echo "flatpak:2"
}

flatpak_config() {

    log "Installing flatpak"
    sudo apt install flatpak
    
    log "Configuring flatpak"
    flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
    ok "Flatpak repo configured"
}
