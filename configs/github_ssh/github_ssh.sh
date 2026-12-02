#!/usr/bin/env bash
#
# creates ssh key into .dotfiles folder,
# create a symlink to expected location and
# add the key to the ssh agent

call_order() {
    echo "github_ssh:10"
}

github_ssh_config() {    
    PCKG_FOLDER="$(get_pckg_folder github_ssh)"
    GITHUB_KEY_PATH="$HOME/.dotfiles/github_key"
    SSH_KEY_PATH="$HOME/.ssh/id_ed25519"
    SSH_EMAIL="minuz.code@gmail.com"
    
    log "Configuring github ssh key"

    if [[ -e $SSH_KEY_PATH ]]; then
        return
    fi
    
    read -rp "Digite sua frase-senha:" SSH_PASSPHRASE
    
    ssh-keygen -t ed25519 -C "$SSH_EMAIL" \
    -N "$SSH_PASSPHRASE" -f "$GITHUB_KEY_PATH"

    cd "$HOME/.ssh"
    ln -s "$GITHUB_KEY_PATH" "$SSH_KEY_PATH"
    cd "$SCRIPT_DIR"

    eval "$(ssh-agent -s)"
    ssh-add "$SSH_KEY_PATH"

    ok "ssh key configured"
}
