#!/usr/bin/env bash
# =============================================================================
# package.sh
# Builds Soplos GRUB Editor's .deb and moves it straight to the shared Descargas
# folder, then removes the whole src-tauri/target directory to free the disk
# space it takes. The next build compiles from scratch.
#
# Usage: ./package.sh
# =============================================================================

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST_DIR="$HOME/Descargas/SoplosApps"
TARGET_DIR="$PROJECT_DIR/src-tauri/target"
BUNDLE_DIR="$TARGET_DIR/release/bundle"

cd "$PROJECT_DIR"
npm run tauri build

mkdir -p "$DEST_DIR"
DEB="$(find "$BUNDLE_DIR/deb" -maxdepth 1 -name '*.deb' -print -quit)"
[[ -n "$DEB" ]] || { echo "ERROR: no .deb found in $BUNDLE_DIR/deb" >&2; exit 1; }

cp "$DEB" "$DEST_DIR/"
echo "Copied: $DEST_DIR/$(basename "$DEB")"

rm -rf "$TARGET_DIR"
echo "Cleaned up: $TARGET_DIR"
