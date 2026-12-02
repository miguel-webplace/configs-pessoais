#!/usr/bin/env bash
#
# installs bun

call_order() {
    echo "bun:7"
}

bun_config() {
    SOURCE="https://bun.sh/install"

    log "Installing bun"
    curl -fsSL "$SOURCE" | bash
    ok "installed bun"
}
