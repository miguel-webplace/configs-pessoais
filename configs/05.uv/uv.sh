#!/usr/bin/env bash
#
# installs uv

uv_config() {
    SOURCE="https://astral.sh/uv/install.sh"

    log "Installing uv"
    curl -LsSf "$SOURCE" | bash
    ok "Installed uv"
}
