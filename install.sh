#!/usr/bin/env bash

# Description : install and configure packages and dotfiles automatically
# Target : Debian 13 (trixie)
#
# See all of them in 'packages.txt'


SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
. "$SCRIPT_DIR/helpers.cfg"

HAVE_SKIP=${1:-none}; shift; SKIPPED=${@:-none}

PACKAGES=$(update_pckgs_list "$HAVE_SKIP" "$SKIPPED")

for pack in ${PACKAGES[@]}; do
    source "$SCRIPT_DIR/configs/$pack/$pack.sh"
    ${pack}_config
done
