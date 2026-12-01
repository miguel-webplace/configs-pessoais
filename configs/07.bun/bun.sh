#!/usr/bin/env bash
#
# installs bun

bun_config() {
    SOURCE="https://bun.sh/install"

    log "Installing bun"
    curl -fsSL "$SOURCE" | bash
    ok "installed bun"
}
