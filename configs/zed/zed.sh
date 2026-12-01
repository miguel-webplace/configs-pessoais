#!/usr/bin/env bash
#
# Configures zed settings

zed_config() {
    PCKG_FOLDER="$SCRIPT_DIR/configs/zed"
    SOURCE="https://zed.dev/install.sh"
    
    log "Installing zed"
    curl -fsSL "$SOURCE" | sh

    log "Setting zed settings to dotfiles folder and create a symlink"
    cp -R "$PCKG_FOLDER/zed_cfgs" "$HOME/.dotfiles/zed"

    ln -s "$HOME/.dotfiles/zed" "$HOME/.config/zed"
    ok "Zed configs folder added"
}
