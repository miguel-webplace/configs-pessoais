#!/usr/bin/env bash
#
# installs balena etcher

call_order() {
    echo "balena_etcher:12"
}

curl_config() {
    PCKG_FOLDER="$(get_pckg_folder balena_etcher)"
    SOURCE="https://github.com/balena-io/etcher/releases/download/v2.1.9/balena-etcher_2.1.9_amd64.deb"

    log "Installing curl"
    wget -P "$PCKG_FOLDER/" "$SOURCE"
    sudo apt install "$PCKG_FOLDER/balena-etcher*.deb"
    rm "$PCKG_FOLDER/"balena-etcher*.deb
    ok "Installed balena etcher"
}
