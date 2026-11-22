#!/usr/bin/env bash
#
# installs bun

bun_config() {

    log "Installing bun"
    curl -fsSL https://bun.sh/install | sh
    ok "installed bun"
}
