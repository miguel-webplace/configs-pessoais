#!/usr/bin/env bash
# installs timeshift
#

timeshift_config() {

    log "Installing timeshift"
    sudo apt install timeshift
    ok "Installed timeshift"
}
