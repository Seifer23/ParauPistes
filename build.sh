#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"

SHARED=(content.js page.js icons)
ALL_TARGETS=(firefox chrome edge)
DIST="$PWD/dist"

usage() {
    cat <<EOF
Usage: ./build.sh [--keep] [target...]

Builds ParauPistes for each browser and writes the zips to dist/:
  dist/paraupistes-<target>-<version>.zip

Targets: ${ALL_TARGETS[*]} (default: all)

Options:
  --keep      also keep dist/<target>/ unpacked, to load it in the browser
              (about:debugging in Firefox, chrome://extensions in Chrome,
              edge://extensions in Edge)
  -h, --help  show this help

Examples:
  ./build.sh                 build every target
  ./build.sh chrome          build only Chrome
  ./build.sh --keep firefox  build Firefox and keep the unpacked folder
EOF
}

keep=false
targets=()
for arg in "$@"; do
    case "$arg" in
        -h|--help) usage; exit 0 ;;
        --keep) keep=true ;;
        -*) echo "error: unknown option '$arg'" >&2; usage >&2; exit 1 ;;
        *) targets+=("$arg") ;;
    esac
done
[ ${#targets[@]} -eq 0 ] && targets=("${ALL_TARGETS[@]}")

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$DIST"

for target in "${targets[@]}"; do
    if [ ! -f "$target/manifest.json" ]; then
        echo "error: unknown target '$target' (no $target/manifest.json)" >&2
        exit 1
    fi

    version=$(sed -n 's/^ *"version": *"\([^"]*\)".*/\1/p' "$target/manifest.json" | head -n 1)
    if [ -z "$version" ]; then
        echo "error: no version found in $target/manifest.json" >&2
        exit 1
    fi

    stage="$tmp/$target"
    zipfile="$DIST/paraupistes-$target-$version.zip"

    mkdir -p "$stage"
    cp -r "${SHARED[@]}" "$stage/"
    cp -r "$target/." "$stage/"

    rm -f "$zipfile"
    (cd "$stage" && zip -qrX "$zipfile" .)
    echo "built $target $version -> dist/$(basename "$zipfile")"

    if $keep; then
        rm -rf "$DIST/$target"
        cp -r "$stage" "$DIST/$target"
        echo "      unpacked -> dist/$target/"
    fi
done
