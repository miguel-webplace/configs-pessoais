#!/usr/bin/env bash
#
# configures zsh as default terminal and set .zshrc file

oh_my_zsh_config() {
    PCKG_FOLDER="$SCRIPT_DIR/configs/oh_my_zsh"
    SOURCE="https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh"

    log "Installing oh-my-zsh"
    curl -fsSL "$SOURCE" | sh

    log "Configuring zsh"
    chsh -s "$(which zsh)"

    cp "$PCKG_FOLDER/.zshrc" "$HOME/.dotfiles/.zshrc"
    
    ln -s "$HOME/.dotfiles/.zshrc" "$HOME/.zshrc"
    cd "$SCRIPT_DIR"

    ok "zsh is now default terminal and .zshrc file is applied"
}
