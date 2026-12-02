#!/usr/bin/env bash
#
# installs uv

call_order() {
    echo "uv:5"
}

uv_config() {
    SOURCE="https://astral.sh/uv/install.sh"

    log "Installing uv"
    curl -LsSf "$SOURCE" | bash
    ok "Installed uv"
}
