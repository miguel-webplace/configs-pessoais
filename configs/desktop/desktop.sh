#!/usr/bin/env bash
#
# Configures some desktop preferences

call_order() {
    echo "desktop:20"
}

desktop_config() {
    PCKG_FOLDER="$(get_pckg_folder desktop)"
    
    log "Setting profile picture"
    
    cp -f "$PCKG_FOLDER/.face" "$HOME/.face"
    cp -f "$PCKG_FOLDER/.face" "$HOME/.face.icon"
    chmod 644 "$HOME/.face.icon" "$HOME/.face"
    
    log "Disable middle-click paste"
    gsettings set org.gnome.desktop.interface gtk-enable-primary-paste false

    log "Raise window when focused"
    gsettings set org.gnome.desktop.wm.preferences auto-raise true
    
    log "Focus on window when mouse hovers"
    gsettings set org.gnome.desktop.wm.preferences focus-mode 'sloppy'

    log "Include maximize and minimize buttons on opened windows"
    gsettings set org.gnome.desktop.wm.preferences button-layout ':minimize,maximize,close'

    log "Set cursor theme to bibata amber"
    CURSOR_FOLDER="/usr/share/icons/BibataAmber"
    sudo mkdir -p "$CURSOR_FOLDER"
    sudo tar -xf "$PCKG_FOLDER/bibata-amber-cursor.tar.xz" -C "$CURSOR_FOLDER"
    sudo mv "$CURSOR_FOLDER/Bibata-Modern-Amber/"* "../$CURSOR_FOLDER/"*
    sudo rm -rf "$CURSOR_FOLDER/Bibata-Modern-Amber"
    gsettings set org.gnome.desktop.interface cursor-theme 'BibataAmber'

    log "Set desktop interface font to Liberation Sans"
    gsettings set org.gnome.desktop.interface font-name 'Liberation Sans'

    ok "All settings were setted"
}
