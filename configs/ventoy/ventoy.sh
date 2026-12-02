#!/usr/bin/env bash
#
# installs ventoy and sets its handler file

call_order() {
    echo "ventoy:13"
}

ventoy_config() {
    SOURCE="https://sourceforge.net/projects/ventoy/files/v1.1.18"
    PCKG_FOLDER="$(get_pckg_folder ventoy)"
    TOOLS_PATH="$HOME/tools/tools"

    log "Installing ventoy"
    mkdir -p $TOOLS_PATH
    wget -P "$TOOLS_PATH/ventoy/" "$SOURCE"
    mv "$TOOLS_PATH/ventoy/"ventoy*.tar.gz "$TOOLS_PATH/ventoy/ventoy.tar.gz"

    cp "$SCRIPT_DIR/$PCKG_FOLDER/ventoy-usb.sh_" "$TOOLS_PATH/ventoy/ventoy-usb.sh"

    cd "$HOME"
    ln -s "$TOOLS_PATH/ventoy/ventoy-usb.sh" "$TOOLS_PATH/../ventoy-usb.sh"
    ok "Installed ventoy"
}
