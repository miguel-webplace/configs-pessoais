#!/usr/bin/env bash
#
# installs yt-down

call_order() {
    echo "yt_down:19"
}

yt_down() {
    PCKG_FOLDER="$(get_pckg_folder yt_down)"
    TOOL_PATH="$HOME/tools/tools"
    SOURCE="https://github.com/miguel-webplace/yt-download.git"
    
    git clone "$SOURCE" "$TOOL_PATH"

    ln -s "$TOOL_PATH/yt-download/yt-down.py" "$TOOL_PATH/../yt_down.py"
}
