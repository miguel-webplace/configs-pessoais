#!/usr/bin/env bash
#
# installs curl

curl_config() {
    SOURCE="curl"

    log "Installing curl"
    sudo apt install "$SOURCE"
    ok "Installed curl"
}
