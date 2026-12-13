#!/bin/sh
# Packages each addon in addons/ into dist/<Addon>-<version>.zip: one folder per zip (ForeverBots also carries
# ForeverBotsLang, which must sit next to it), forward-slash paths, and the GPL text beside the code.
# Usage: tools/package.sh <version>
set -eu
version=${1:?usage: tools/package.sh <version>}
src=addons
rm -rf dist build/stage && mkdir -p dist
pack() {   # pack <zip name> <folder>...
    name=$1; shift
    stage=build/stage/$name
    mkdir -p "$stage"
    for f in "$@"; do
        test -f "$src/$f/$f.toc" || { echo "missing $src/$f/$f.toc" >&2; exit 1; }
        cp -R "$src/$f" "$stage/$f"
        test -f "$stage/$f/COPYING" || cp LICENSE "$stage/$f/COPYING"
    done
    (cd "$stage" && zip -qrX "$OLDPWD/dist/$name-$version.zip" "$@")
    echo "dist/$name-$version.zip"
}
pack ForeverBots ForeverBots ForeverBotsLang
pack ForeverBotsPanel ForeverBotsPanel
pack ForeverDots ForeverDots
pack ForeverCombatNameplates ForeverCombatNameplates
pack ForeverGMPanel ForeverGMPanel
