#!/bin/bash
# Package the module as a .deb for Maemo 5: make -C apps/gothi-copyparty deb
# Output: /project/build/deb/gothi-copyparty_<VERSION>-<REV>_armel.deb
set -euo pipefail
PROJ=/project
. "$PROJ/scripts/debpack.sh"

PKG=gothi-copyparty
VERSION="${VERSION:-0.2.0}"
OUT="$PROJ/build/out/gothi-copyparty-$VERSION"
STAGE="$PROJ/build/deb/stage-$PKG"
HERE="$PROJ/apps/gothi-copyparty"
[ -f "$OUT/module/module.json" ] || { echo "Missing build output in $OUT, run build.sh first (make build)"; exit 1; }

rm -rf "$STAGE"
mkdir -p "$STAGE/opt/gothi/modules"
cp -r "$OUT/module" "$STAGE/opt/gothi/modules/copyparty"
DEBPACK_ICON="$PROJ/apps/copyparty/icon.png"

SECTION=user/utilities
DEPENDS="gothi (>= 0.5.1), copyparty, curl"
DISPLAY_NAME="gothi: file server switch"
SHORT_DESC="Module for gothi: switch the file server (copyparty) on and off"
LONG_DESC="Adds the entry File server to the menu Modules of gothi (restart gothi after the installation): the screen shows whether the file server runs, OK starts or stops it and the address to type in the browser of your computer is shown while it runs.
It only calls the command copyparty-share of the package copyparty; nothing else is installed.
Upstream: https://github.com/n900-resurrection/nokia-n900-apps"
debpack_build
