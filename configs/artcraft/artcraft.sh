#!/usr/bin/env bash
#
# downloads and installs artcraft launchcer

call_order() {
    echo "artcraft:18"
}

artcraft_config() {
    PCKG_FOLDER="$(get_pckg_folder artcraft)"
    SOURCE="https://github.com/storytold/craft-launcher/releases/download/v0.19.2/artcraft-launcher-0.19.2-linux-x86_64.deb"

    log "Downloading artcraft launcher"
    wget -P "$PCKG_FOLDER/" $SOURCE

    log "Installing artcraft laucher..."
    sudo apt install "$PCKG_FOLDER/"artcraft-launcher*.deb
    rm "$PCKG_FOLDER/"artcraft-launcher*.deb
    ok "Installation completed"
}
