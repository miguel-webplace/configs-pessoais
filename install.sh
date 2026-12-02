#!/usr/bin/env bash

# Description : install and configure packages and dotfiles automatically
# Target : Debian 13 (trixie)
#
# See all of them in 'packages.txt'

# Make sure to run as non-root user
# if [[ $EUID -eq 0 ]]; then
#     echo "Run this script as your normal user (it uses sudo when needed)." >&2
#     exit 1
# fi
# ---------------- >

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

set -euo pipefail

. "$SCRIPT_DIR/helpers.cfg"

update_pckgs_list

PACKAGES=()
while IFS= read -r line; do
  PACKAGES+=("$line")
done < "$SCRIPT_DIR/packages.txt"

packnum=1
for pack in ${PACKAGES[@]}; do
    packorder=$(printf "%02d" $packnum)
    source "$SCRIPT_DIR/configs/$packorder.$pack/$pack.sh"
    ${pack}_config
    packnum=$((packnum+1))
done
