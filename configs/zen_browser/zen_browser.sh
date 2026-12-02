#!/usr/bin/env bash
#
# Installs zen browser

call_order() {
    echo "zen_browser:17"
}

zen_browser_config() {

    log "Installing zen browser"
    flatpak install -y app.zen_browser.zen    
    ok "Installed ze browser"
}
