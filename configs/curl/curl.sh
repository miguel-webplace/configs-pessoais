#!/usr/bin/env bash
#
# installs curl

call_order() {
    echo "curl:1"
}

curl_config() {
    SOURCE="curl"

    log "Installing curl"
    sudo apt install "$SOURCE"
    ok "Installed curl"
}
