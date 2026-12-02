#!/usr/bin/env bash
#
# Installs ffmpeg

call_order() {
    echo "ffmpeg:11"
}

ffmpeg_config() {

    log "Installing zen browser"
    sudo apt install ffmpeg
    ok "Installed ffmpeg"
}
