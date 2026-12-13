#!/bin/sh
# Packages each Forever addon from UPSTREAM into dist/<Addon>-<version>.zip: one folder per zip (ForeverBots also
# carries ForeverBotsLang, which must sit next to it), forward-slash paths, and the GPL text beside the code.
# Usage: tools/package.sh <version>
set -eu
version=${1:?usage: tools/package.sh <version>}
. ./UPSTREAM
src=build/upstream
if [ "$(git -C "$src" rev-parse HEAD 2>/dev/null)" != "$REF" ]; then
    rm -rf "$src" && mkdir -p "$src"
    git -C "$src" init -q
    git -C "$src" remote add origin "$REPO"
    git -C "$src" sparse-checkout set --no-cone "/$DIR/"
    git -C "$src" fetch -q --depth 1 --filter=blob:none origin "$REF"
    git -C "$src" checkout -q FETCH_HEAD
fi
rm -rf dist build/stage && mkdir -p dist
pack() {   # pack <zip name> <folder>...
    name=$1; shift
    stage=build/stage/$name
    mkdir -p "$stage"
    for f in "$@"; do
        test -f "$src/$DIR/$f/$f.toc" || { echo "missing $f in $REF" >&2; exit 1; }
        cp -R "$src/$DIR/$f" "$stage/$f"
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
