#!/usr/bin/env bash
# installs timeshift
#

call_order() {
    echo "timeshift:14"
}

timeshift_config() {

    log "Installing timeshift"
    sudo apt install timeshift
    ok "Installed timeshift"
}
