#!/usr/bin/env bash
#
# configures machine name to other devices on the network

call_order() {
    echo "localsend:15"
}

localsend_config() {
    PCKG_FOLDER="$(get_pckg_folder localsend)"
    LOCALSEND_CONFIG="var/app/org.localsend.localsend_app/data/shared_preferences.json"
    LOCALSEND_DEVICE_NAME="minuz-notebook"
    
    log "Installing localsend"
    flatpak install -y "org.localsend.localsend_app"

    log "Configuring localsend"
    

    mkdir -p "$LOCALSEND_CONFIG"
    bash "$PCKG_FOLDER/localsend.py"
    ok "Device name changed"
}
