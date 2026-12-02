#!/usr/bin/env bash
#
# Configures some gitconfig file

call_order() {
    echo "git:3"
}

git_config() {
    PCKG_FOLDER="$(get_pckg_folder git)"
    log "Installing git"
    sudo apt install git
    
    log "Add gitconfig file to dotfiles and create a symlink"
    cp "$PCKG_FOLDER/.gitconfig" "$HOME/.dotfiles/.gitconfig"

    if [[ -e "$HOME/.gitconfig" ]]; then
        ok "gitconfig file already exists, skipping"
        return
    fi
    ln -s "$HOME/.dotfiles/.gitconfig" "$HOME/.gitconfig"
    
    ok "gitconfig file added"
}
