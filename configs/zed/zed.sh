#!/usr/bin/env bash
#
# Configures zed settings

call_order() {
    echo "zed:16"
}

zed_config() {
    PCKG_FOLDER="$(get_pckg_folder zed)"
    SOURCE="https://zed.dev/install.sh"
    
    log "Installing zed"
    curl -fsSL "$SOURCE" | sh

    log "Setting zed settings to dotfiles folder and create a symlink"
    cp -R "$PCKG_FOLDER/zed_cfgs" "$HOME/.dotfiles/zed"

    if [[ -d "$HOME/.config/zed" ]]; then
        ok "zed config already exists, skipping"
        return
    fi
    ln -s "$HOME/.dotfiles/zed" "$HOME/.config/zed"
    ok "Zed configs folder added"
}
