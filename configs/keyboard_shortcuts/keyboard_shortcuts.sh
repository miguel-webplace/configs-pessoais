#!/bin/bash


call_order() {
    echo "keyboard_shortcuts:21"
}
keyboard_shortcuts() {
    
KEY_PATH="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings"
GSETTINGS_CMD="gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$KEY_PATH"


gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings \
"['$KEY_PATH/custom0/', '$KEY_PATH/custom1/', '$KEY_PATH/custom2/', '$KEY_PATH/custom3/', '$KEY_PATH/custom4/', '$KEY_PATH/custom5/']"

# open zed
$GSETTINGS_CMD/custom0/ name "open zed"
$GSETTINGS_CMD/custom0/ command "/home/miguel_andrade/.local/zed.app/bin/zed"
$GSETTINGS_CMD/custom0/ binding "<Alt>F11"

# open zen browser
$GSETTINGS_CMD/custom1/ name "open zen browser"
$GSETTINGS_CMD/custom1/ command "/var/lib/flatpak/exports/bin/app.zen_browser.zen"
$GSETTINGS_CMD/custom1/ binding "<Alt>F12"

# open file manager
$GSETTINGS_CMD/custom2/ name "open file manager"
$GSETTINGS_CMD/custom2/ command "xdg-open ."
$GSETTINGS_CMD/custom2/ binding "<Alt>F9"

# open terminal
$GSETTINGS_CMD/custom3/ name "open terminal"
$GSETTINGS_CMD/custom3/ command "gnome-terminal"
$GSETTINGS_CMD/custom3/ binding "<Alt>F10"

# external screen horizontal mode
$GSETTINGS_CMD/custom4/ name "open file manager"
$GSETTINGS_CMD/custom4/ command "gdctl set --logical-monitor --primary --monitor eDP-1 -t normal --logical-monitor --monitor HDMI-1 --left-of eDP-1 -t normal"
$GSETTINGS_CMD/custom4/ binding "Ctrl-<Alt>o"

# external screen vertical mode
$GSETTINGS_CMD/custom5/ name "external screen vertical mode"
$GSETTINGS_CMD/custom5/ command "gdctl set --logical-monitor --primary --monitor eDP-1 -t normal --logical-monitor --monitor HDMI-1 --left-of eDP-1 -t 90  
"
$GSETTINGS_CMD/custom5/ binding "Ctrl-<Slt>i"
}
