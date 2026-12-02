#!/usr/bin/env bash
#
# configures zsh as default terminal and set .zshrc file

call_order() {
    echo "oh_my_zsh:6"
}

oh_my_zsh_config() {
    PCKG_FOLDER="$(get_pckg_folder oh_my_zsh)"
    SOURCE="https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh"

    log "Installing zsh"
    if [[ -e "$HOME/.oh-my-zsh" ]]; then
        ok "oh-my-zsh file already exists, skipping"
        return
    fi
    
    sudo apt install zsh
    log "Installing oh-my-zsh"
    curl -fsSL "$SOURCE" | sh

    log "Configuring zsh"
    chsh -s "$(which zsh)"

    if [[ -e "$HOME/.zshrc" ]]; then
        ok "zshrc file already exists, skipping"
        return
    fi
    ln -s "$HOME/.dotfiles/.zshrc" "$HOME/.zshrc"

    ok "zsh is now default terminal and .zshrc file is applied"
}
